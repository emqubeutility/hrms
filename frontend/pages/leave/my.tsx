import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { useToast } from '../../lib/toast';
import { useAuth } from '../../lib/auth';
import { LEAVE_STATUS_LABEL, LeaveApplication, LeaveBalance, LeavePreview, LeaveType, REASON_TEXT, applyLeave, cancelLeave, fmtDays, uploadLeaveDocument, updateLeave, getMyLeaveTypes, getMyBalances, getMyLeave, previewLeave } from '../../lib/leave-api';
import { DateField, SelectField, TextAreaField } from '../../components/Field';
import DateRangeInput from '../../components/DateRangeInput';
import Select from '../../components/Select';
import Modal from '../../components/Modal';
import DateInput from '../../components/DateInput';
import LeaveDocumentsModal from '../../components/leave/LeaveDocumentsModal';
import Pagination from '../../components/Pagination';
import { usePagedRows } from '../../lib/usePagedRows';

// The local date, not the UTC one (which is still yesterday just after midnight in the Gulf and India).
const today = () => new Date().toLocaleDateString('en-CA');
const STATUS_PILL: Record<string, string> = { PENDING: 'warn', MANAGER_APPROVED: 'warn', APPROVED: '', REJECTED: 'bad', CANCELLED: 'off' };
/** How far the request has got: [text, state]. */
const STEPS: Record<string, [string, string][]> = {
  PENDING: [['Sent', 'done'], ['Waiting for manager', '']],
  MANAGER_APPROVED: [['Sent', 'done'], ['Manager approved', 'done'], ['Waiting for HR', '']],
  APPROVED: [['Sent', 'done'], ['Approved', 'done']],
  REJECTED: [['Sent', 'done'], ['Rejected', 'stop']],
  CANCELLED: [['Sent', 'done'], ['Cancelled', 'stop']],
};
const TABS = ['Upcoming', 'Waiting', 'History', 'All'] as const;
type Tab = (typeof TABS)[number];
const waitingFor = (a: LeaveApplication) => a.status === 'PENDING' || a.status === 'MANAGER_APPROVED';
const upcoming = (a: LeaveApplication) => (waitingFor(a) || a.status === 'APPROVED') && a.toDate >= today();
const IN_TAB: Record<Tab, (a: LeaveApplication) => boolean> = { Upcoming: upcoming, Waiting: waitingFor, History: (a) => !upcoming(a) && !waitingFor(a), All: () => true };
/** The three balance cards, by leave type code; other tracked types fill in when one is missing. */
const FEATURED = ['AL', 'ML-CERT', 'COMPOFF'];
const COLORS = ['rgb(var(--brand-600, 79 70 229))', '#2563eb', '#d97706'];
const groupOf = (code: string) => (/^(AL|COMPOFF)/.test(code) ? 'Annual' : /^ML/.test(code) ? 'Medical' : /^(MAT|PAR|BRV)/.test(code) ? 'Family' : 'Other');
const GROUPS = ['Annual', 'Medical', 'Family', 'Other'];
const KIND_TONE: Record<string, string> = { LEAVE: 'text-gray-900', HALF_DAY: 'text-gray-900', OFF_NOT_COUNTED: 'text-gray-400', SANDWICH_WEEKLY_OFF: 'text-purple-700', SANDWICH_HOLIDAY: 'text-purple-700' };
const nice = (d: string, year = false) => new Date(`${d}T00:00:00Z`).toLocaleDateString('en-GB', { weekday: 'short', day: 'numeric', month: 'short', ...(year ? { year: 'numeric' } : {}), timeZone: 'UTC' });

/** The whole ring is the balance: the solid part is free to take, the light part is waiting for approval. */
function Ring({ balance, available, pending }: { balance: number; available: number; pending: number }) {
  const share = (n: number) => (balance > 0 ? Math.max(0, Math.min(100, (n / balance) * 100)) : 0);
  const free = share(available), wait = Math.min(share(pending), 100 - free);
  const arc = (len: number, from: number, opacity: number) =>
    len > 0 && <circle cx="50" cy="50" r="42" fill="none" stroke="var(--c)" strokeWidth="10" strokeLinecap="round" pathLength={100} strokeDasharray={`${Math.max(len - 3, 0.1)} 100`} strokeDashoffset={-from} opacity={opacity} />;
  return (
    <span className="gauge">
      <svg viewBox="0 0 100 100" aria-hidden="true">
        <circle cx="50" cy="50" r="42" fill="none" stroke="var(--c)" strokeWidth="10" opacity={0.1} />
        {arc(free, 0, 1)}
        {arc(wait, free, 0.35)}
      </svg>
      <span><b>{fmtDays(available)}</b><small>days left</small></span>
    </span>
  );
}

/** An employee's balances, a leave form with a live count of the days it will take, and their applications. */
export default function MyLeavePage() {
  const { isAuthenticated } = useAuth();
  const [types, setTypes] = useState<LeaveType[]>([]);
  const [balances, setBalances] = useState<LeaveBalance[]>([]);
  const [apps, setApps] = useState<LeaveApplication[]>([]);
  // Every application, without filters, for the month chart.
  const [allApps, setAllApps] = useState<LeaveApplication[]>([]);
  const [tab, setTab] = useState<Tab>('All');
  const inTab = useMemo(() => apps.filter(IN_TAB[tab]), [apps, tab]);
  const paged = usePagedRows(inTab, 10);
  const [form, setForm] = useState({ leaveTypeId: '', fromDate: today(), toDate: today(), half: '' as '' | 'FIRST' | 'SECOND', reason: '', eventDate: '', variant: '' });
  const [preview, setPreview] = useState<LeavePreview | null>(null);
  const [previewError, setPreviewError] = useState('');
  const [error, setError] = useState('');
  // Leave whose documents are open in the popup (id of the leave application, and a label for the title).
  const [docsFor, setDocsFor] = useState<{ id: number; label: string } | null>(null);
  const toast = useToast();
  /** This page's own messages (more helpful than the default) appear as toasts. */
  const setNotice = (m: string) => {
    if (m) toast.success(m);
  };
  const [busy, setBusy] = useState(false);
  const [docFile, setDocFile] = useState<File | null>(null);
  const [applying, setApplying] = useState(false);
  // Set while a pending leave is being edited (the same form, saved as an update).
  const [editingId, setEditingId] = useState<number | null>(null);
  const [filters, setFilters] = useState({ status: '', leaveTypeId: '', from: '', to: '' });
  const filtered = Object.values(filters).some(Boolean);

  const reload = useCallback(async () => {
    try {
      const [b, a, every] = await Promise.all([getMyBalances(), getMyLeave(filters), getMyLeave()]);
      setAllApps(every.data);
      setBalances(b.data);
      setApps(a.data);
    } catch (e: any) {
      setError(e.message || 'Could not load your leave');
    }
  }, [filters]);

  useEffect(() => {
    if (isAuthenticated) getMyLeaveTypes().then((r) => setTypes(r.data)).catch(() => {});
  }, [isAuthenticated]);

  // Loads again whenever a filter changes.
  useEffect(() => {
    if (isAuthenticated) reload();
  }, [isAuthenticated, reload]);

  const type = types.find((t) => String(t.id) === form.leaveTypeId);
  const single = form.fromDate === form.toDate;
  const docNeeded = !!type?.requiresDocument && !!preview && preview.totalDays > (type?.documentAfterDays ?? 0);

  // Live count of the days: weekly offs, holidays and the sandwich rule are worked out on the server.
  useEffect(() => {
    setPreview(null);
    setPreviewError('');
    if (!form.leaveTypeId || !form.fromDate || !form.toDate || form.toDate < form.fromDate) return;
    const t = setTimeout(() => {
      previewLeave({ leaveTypeId: Number(form.leaveTypeId), fromDate: form.fromDate, toDate: form.toDate, halfDayPart: single && form.half ? form.half : undefined, eventDate: form.eventDate || undefined, variant: form.variant || undefined }, editingId ?? undefined)
        .then((r) => setPreview(r.data))
        .catch((e) => setPreviewError(e.message || 'Could not work out the days'));
    }, 350);
    return () => clearTimeout(t);
  }, [form.leaveTypeId, form.fromDate, form.toDate, form.half, form.eventDate, form.variant, single, editingId]);

  const openApply = (leaveTypeId = '') => {
    setError('');
    setNotice('');
    setPreview(null);
    setPreviewError('');
    setForm({ leaveTypeId, fromDate: today(), toDate: today(), half: '', reason: '', eventDate: '', variant: '' });
    setDocFile(null);
    setEditingId(null);
    setApplying(true);
  };

  /** Opens the form filled with a leave that is still waiting for a decision. */
  const openEdit = (a: LeaveApplication) => {
    setError('');
    setNotice('');
    setPreview(null);
    setPreviewError('');
    setForm({
      leaveTypeId: String(a.leaveType.id),
      fromDate: a.fromDate,
      toDate: a.toDate,
      half: (a.halfDayPart ?? '') as '' | 'FIRST' | 'SECOND',
      reason: a.reason ?? '',
      eventDate: '',
      variant: a.variant ?? '',
    });
    setDocFile(null);
    setEditingId(a.id);
    setApplying(true);
  };

  const submit = async () => {
    // A leave type that needs a document must have one when the leave is longer than its limit.
    if (docNeeded && !docFile) return setError(`${type?.name} needs a supporting document. Choose the file to attach.`);
    setBusy(true);
    setError('');
    setNotice('');
    try {
      const payload = { leaveTypeId: Number(form.leaveTypeId), fromDate: form.fromDate, toDate: form.toDate, halfDayPart: single && form.half ? form.half : undefined, eventDate: form.eventDate || undefined, variant: form.variant || undefined, reason: form.reason.trim() || undefined };
      const saved = editingId !== null ? await updateLeave(editingId, payload) : await applyLeave(payload);
      if (docFile) {
        try {
          await uploadLeaveDocument(saved.data.id, docFile);
        } catch (e: any) {
          setError(`The leave was saved but the document was not attached: ${e.message || 'upload failed'}. Attach it from the list below.`);
        }
      }
      setNotice(editingId !== null ? 'Leave changed. Waiting for approval.' : 'Leave sent for approval');
      setApplying(false);
      await reload();
    } catch (e: any) {
      setError(e.message || 'Could not apply');
    } finally {
      setBusy(false);
    }
  };

  const cancel = async (a: LeaveApplication) => {
    if (!window.confirm(`Cancel ${a.leaveType.name} from ${a.fromDate} to ${a.toDate}?`)) return;
    setError('');
    try {
      await cancelLeave(a.id);
      await reload();
    } catch (e: any) {
      setError(e.message || 'Could not cancel');
    }
  };

  const tracked = balances.filter((b) => b.balanceTracking);
  const featured = [...tracked.filter((b) => FEATURED.includes(b.code)).sort((x, y) => FEATURED.indexOf(x.code) - FEATURED.indexOf(y.code)), ...tracked.filter((b) => !FEATURED.includes(b.code))].slice(0, 3);
  const year = today().slice(0, 4);
  const months = Array.from({ length: 12 }, (_, m) =>
    allApps.filter((a) => (waitingFor(a) || a.status === 'APPROVED') && a.fromDate.startsWith(`${year}-${String(m + 1).padStart(2, '0')}`)).reduce((sum, a) => sum + Number(a.totalDays), 0));
  const most = Math.max(5, ...months);
  const options = GROUPS.flatMap((g) => types.filter((t) => groupOf(t.code) === g).map((t) => {
    const b = tracked.find((x) => x.leaveTypeId === t.id);
    return { value: String(t.id), label: b ? `${t.name} (${fmtDays(b.available)} days)` : t.name, hint: g };
  }));
  const close = () => { setApplying(false); setError(''); };

  return (
    <div className="el lv">
      <div className="el-head">
        <div>
          <h2>My leave</h2>
          <p>Your balances, what you have asked for, and how far each request has got.</p>
        </div>
        <button type="button" className="add" onClick={() => openApply()}>+ Apply for leave</button>
      </div>

      {error && !applying && <p role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{error}</p>}

      <div className="bals">
        {featured.map((b, n) => (
          <button key={b.leaveTypeId} type="button" className="bal" style={{ '--c': COLORS[n] } as React.CSSProperties} onClick={() => openApply(String(b.leaveTypeId))}>
            <Ring balance={b.balance} available={b.available} pending={b.pending} />
            <span>
              <strong>{b.name}</strong>
              <small><i />{fmtDays(b.available)} available</small>
              {b.pending > 0 && <small><i className="wait" />{fmtDays(b.pending)} waiting approval</small>}
              {b.nextExpiry && <small>Some expires {b.nextExpiry}</small>}
              <em>Apply →</em>
            </span>
          </button>
        ))}
        <button type="button" className="bal more" onClick={() => openApply()}>
          <span className="plus" aria-hidden="true">+</span>
          <span>
            <strong>Other leave</strong>
            <small>{Math.max(0, types.length - featured.length)} more types</small>
            <small>Choose one when applying</small>
          </span>
        </button>
      </div>

      <section className="panel year">
        <h3>Leave in {year}</h3>
        <p>Days taken or waiting, by the month the leave starts</p>
        <div className="months">
          {months.map((days, m) => {
            const name = new Date(Date.UTC(2000, m, 1)).toLocaleDateString('en-GB', { month: 'short', timeZone: 'UTC' });
            return (
              <div key={name} title={`${name}: ${fmtDays(days)} days`}>
                <span>{days > 0 && <s style={{ height: `${(days / most) * 100}%` }} />}</span>
                {name}
              </div>
            );
          })}
        </div>
      </section>

      <section className="panel">
        <div role="tablist" className="tabs">
          {TABS.map((t) => (
            <button key={t} type="button" role="tab" aria-selected={tab === t} onClick={() => { setTab(t); paged.pagination.onPageChange(1); }}>{t}<em>{apps.filter(IN_TAB[t]).length}</em></button>
          ))}
        </div>
        <div className="tools">
          <Select aria-label="Status" className="filter" value={filters.status} onChange={(e) => setFilters({ ...filters, status: e.target.value })}>
            <option value="">Any status</option>
            <option value="PENDING">Waiting for approval</option>
            <option value="APPROVED">Approved</option>
            <option value="REJECTED">Rejected</option>
            <option value="CANCELLED">Cancelled</option>
          </Select>
          <Select aria-label="Leave type" className="filter" value={filters.leaveTypeId} onChange={(e) => setFilters({ ...filters, leaveTypeId: e.target.value })}>
            <option value="">All types</option>
            {types.map((t) => <option key={t.id} value={t.id}>{t.name}</option>)}
          </Select>
          <DateInput aria-label="From" placeholder="From" className="filter day" value={filters.from} max={filters.to || undefined} onChange={(v) => setFilters({ ...filters, from: v })} />
          <DateInput aria-label="To" placeholder="To" className="filter day" value={filters.to} min={filters.from || undefined} onChange={(v) => setFilters({ ...filters, to: v })} />
          {filtered && <button type="button" className="clear" onClick={() => setFilters({ status: '', leaveTypeId: '', from: '', to: '' })}>Clear filters</button>}
        </div>

        <ul className="reqs">
          {paged.pageRows.map((a) => (
            <li key={a.id}>
              <div className="when">
                <b>{a.fromDate.slice(8)}</b>
                {new Date(`${a.fromDate}T00:00:00Z`).toLocaleDateString('en-GB', { month: 'short', timeZone: 'UTC' })}
              </div>
              <div>
                <strong>{a.leaveType.name}{a.variant ? ` · ${a.variant}` : ''}</strong> <span className={`pill ${STATUS_PILL[a.status] ?? ''}`}>{LEAVE_STATUS_LABEL[a.status]}</span>
                <p>
                  {nice(a.fromDate, true)}{a.toDate !== a.fromDate ? ` to ${nice(a.toDate, true)}` : a.halfDayPart ? ` (${a.halfDayPart.toLowerCase()} half)` : ''} · {a.totalDays} day{Number(a.totalDays) === 1 ? '' : 's'}
                  {a.sandwichDays > 0 ? ` (incl. ${a.sandwichDays} sandwich)` : ''}
                </p>
                {(a.decisionNote || a.reason) && <p className="why">{a.decisionNote || a.reason}</p>}
                <ol className="steps">{(STEPS[a.status] ?? []).map(([text, state]) => <li key={text} className={state}>{text}</li>)}</ol>
              </div>
              <div className="acts">
                {(a.hasAttachment || (a.status === 'PENDING' && types.find((t) => t.id === a.leaveType.id)?.requiresDocument)) && <button type="button" onClick={() => setDocsFor({ id: a.id, label: `${a.leaveType.name}, ${a.fromDate}${a.toDate !== a.fromDate ? ` to ${a.toDate}` : ''}` })} className="view">Documents{a.attachments?.length ? ` (${a.attachments.length})` : ''}</button>}{docsFor?.id === a.id && <LeaveDocumentsModal applicationId={a.id} title={docsFor.label} canManage={a.status === 'PENDING'} onChanged={reload} onClose={() => setDocsFor(null)} />}
                {a.status === 'PENDING' && <button type="button" className="view" onClick={() => openEdit(a)}>Edit</button>}
                {(a.status === 'PENDING' || a.status === 'MANAGER_APPROVED' || (a.status === 'APPROVED' && a.fromDate > today())) && <button type="button" className="view" onClick={() => cancel(a)}>Cancel</button>}
              </div>
            </li>
          ))}
        </ul>
        {inTab.length === 0 && <div className="empty">{filtered ? 'No leave matches these filters.' : tab === 'All' ? 'No leave yet.' : 'Nothing here.'}</div>}
        {inTab.length > 0 && <Pagination {...paged.pagination} />}
      </section>

      {applying && (
        <Modal
          themed
          size="lg"
          title={editingId !== null ? 'Edit leave request' : 'Apply for leave'}
          subtitle={editingId !== null ? 'Change the type, dates or reason. It stays waiting for approval.' : 'The days are counted before you send it.'}
          busy={busy}
          onClose={close}
          footer={
            <>
              <button type="button" className="btn" onClick={close} disabled={busy}>Cancel</button>
              <button type="button" className="btn pri" onClick={submit} disabled={busy || !preview || !preview.enough}>{busy ? 'Saving…' : editingId !== null ? 'Save changes' : preview && preview.requiresApproval === false ? 'Apply' : 'Send for approval'}</button>
            </>
          }
        >
          <div className="lv-form">
            <div className="left">
              {error && <p role="alert" className="fail">{error}</p>}
              <div>
                <p className="lab">Leave type</p>
                <Select aria-label="Leave type" className="lv-select" placeholder="Choose a leave type" options={options} value={form.leaveTypeId} onValueChange={(v) => setForm({ ...form, leaveTypeId: v })} />
              </div>
              <div>
                <p className="lab">Dates: pick the first day, then the last day</p>
                <p className="picked">{nice(form.fromDate, true)}{form.toDate !== form.fromDate ? ` → ${nice(form.toDate, true)}` : ''}</p>
                <DateRangeInput from={form.fromDate} to={form.toDate} onChange={(fromDate, toDate) => setForm((f) => ({ ...f, fromDate, toDate }))} />
              </div>
              {type?.variants?.length ? (
                <SelectField label={type.variantLabel || 'Choose one'} value={form.variant} onChange={(v) => setForm({ ...form, variant: v })}>
                  <option value="">Choose…</option>
                  {type.variants.map((v) => <option key={v.label} value={v.label}>{v.label} (up to {v.maxDays} days)</option>)}
                </SelectField>
              ) : null}
              {type?.eventWindowMonths ? (
                <DateField label={type.eventLabel || 'Event date'} value={form.eventDate} onChange={(v) => setForm({ ...form, eventDate: v })} hint={`The leave must be taken within ${type.eventWindowMonths} months of this date.`} />
              ) : null}
              {single && type?.allowHalfDay && (
                <SelectField label="Part of the day" value={form.half || 'FULL'} onChange={(v) => setForm({ ...form, half: v === 'FULL' ? '' : (v as 'FIRST' | 'SECOND') })}>
                  <option value="FULL">Full day</option>
                  <option value="FIRST">First half</option>
                  <option value="SECOND">Second half</option>
                </SelectField>
              )}
              {type?.requiresDocument ? (
                <label className="drop">
                  <b>{docFile ? docFile.name : 'Choose a supporting document'}</b>
                  <br />
                  {docNeeded ? 'Required' : 'Optional for this length'} · PDF, JPG or PNG, up to 10 MB
                  <input type="file" accept=".pdf,.jpg,.jpeg,.png,application/pdf,image/jpeg,image/png" onChange={(e) => setDocFile(e.target.files?.[0] ?? null)} />
                </label>
              ) : null}
              <TextAreaField label="Reason" rows={2} maxLength={300} value={form.reason} onChange={(v) => setForm({ ...form, reason: v })} />
            </div>

            <div className="sum">
              <h3>What this will take</h3>
          {previewError && <p className="mt-3 rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{previewError}</p>}
          {!preview && !previewError && <p className="mt-3 text-sm text-gray-500">{form.leaveTypeId ? 'Counting the days…' : 'Choose a leave type and dates to see the days counted.'}</p>}
          {preview && (
            <div className="mt-3 space-y-3">
              <p className="text-3xl font-semibold text-gray-900">{preview.totalDays} <span className="text-base font-normal text-gray-500">day{preview.totalDays === 1 ? '' : 's'}</span></p>
              {preview.sandwichDays > 0 && <p className="rounded-lg bg-purple-50 px-3 py-2 text-sm text-purple-800">{preview.requestedDays} day(s) you asked for plus {preview.sandwichDays} off day(s) counted by the sandwich leave rule.</p>}
              {preview.available !== null && <p className={`text-sm ${preview.enough ? 'text-gray-600' : 'font-medium text-red-700'}`}>{preview.enough ? `Your available balance is ${fmtDays(preview.available)} day(s).` : `Not enough balance: ${fmtDays(preview.available)} available.`}</p>}
              {preview.warnings.map((w) => <p key={w} className="rounded-lg bg-amber-50 px-3 py-2 text-sm text-amber-800">{w}</p>)}
              <div className="max-h-56 overflow-auto rounded-lg border border-gray-200">
                <table className="min-w-full text-sm">
                  <tbody className="divide-y divide-gray-100">
                    {preview.days.map((d) => (
                      <tr key={d.date}>
                        <td className="px-3 py-1.5 font-mono text-[13px] text-gray-700">{d.date} <span className="text-gray-400">{new Date(`${d.date}T00:00:00Z`).toLocaleDateString(undefined, { weekday: 'short', timeZone: 'UTC' })}</span></td>
                        <td className={`px-3 py-1.5 ${KIND_TONE[d.reason]}`}>{REASON_TEXT[d.reason]}</td>
                        <td className="px-3 py-1.5 text-right text-gray-700">{d.days || ''}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>
          )}
            </div>
          </div>
        </Modal>
      )}
    </div>
  );
}
