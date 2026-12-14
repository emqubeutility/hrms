import React, { useEffect, useState } from 'react';
import { useToast } from '../../lib/toast';
import { LeaveApplication, LeavePreview, LeaveType, REASON_TEXT, decideLeave, fmtDays, getEditTypes, previewLeave, updateLeave } from '../../lib/leave-api';
import Modal from '../Modal';
import DateRangeInput from '../DateRangeInput';
import LeaveDocumentsModal from './LeaveDocumentsModal';
import { DateField, SelectField, TextAreaField } from '../Field';

/** Change a waiting leave from the team list: the employee, their manager or HR. The server checks who may. */
export default function EditLeaveModal({ application: a, canManageDocuments, onDocumentsChanged, onClose, onSaved }: { application: LeaveApplication; canManageDocuments: boolean; onDocumentsChanged: () => void; onClose: () => void; onSaved: () => void }) {
  const [types, setTypes] = useState<LeaveType[]>([]);
  const [form, setForm] = useState({ leaveTypeId: String(a.leaveType.id), fromDate: a.fromDate, toDate: a.toDate, half: a.halfDayPart ?? 'FULL', variant: a.variant ?? '', eventDate: '', reason: a.reason ?? '' });
  const [preview, setPreview] = useState<LeavePreview | null>(null);
  const [previewError, setPreviewError] = useState('');
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);
  const toast = useToast();

  const type = types.find((t) => String(t.id) === form.leaveTypeId);
  const single = form.fromDate === form.toDate;
  const payload = {
    leaveTypeId: Number(form.leaveTypeId),
    fromDate: form.fromDate,
    toDate: form.toDate,
    halfDayPart: single && form.half !== 'FULL' ? (form.half as 'FIRST' | 'SECOND') : undefined,
    variant: form.variant || undefined,
    eventDate: form.eventDate || undefined,
    reason: form.reason.trim() || undefined,
  };

  useEffect(() => {
    getEditTypes(a.id).then((r) => setTypes(r.data)).catch((e: any) => setError(e.message || 'Could not load the leave types'));
  }, [a.id]);

  useEffect(() => {
    setPreview(null);
    setPreviewError('');
    let stale = false;
    const t = setTimeout(() => {
      previewLeave(payload, a.id)
        .then((r) => { if (!stale) setPreview(r.data); })
        .catch((e) => { if (!stale) setPreviewError(e.message || 'Could not work out the days'); });
    }, 350);
    return () => { stale = true; clearTimeout(t); };
    // The reason does not change the count.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [form.leaveTypeId, form.fromDate, form.toDate, form.half, form.variant, form.eventDate]);

  // HR confirms what the manager approved; otherwise it is an approval.
  const verb = a.status === 'MANAGER_APPROVED' ? 'confirm' : 'approve';

  const save = async (approve = false) => {
    setBusy(true);
    setError('');
    let saved = false;
    try {
      await updateLeave(a.id, payload);
      saved = true;
      if (approve) await decideLeave(a.id, true);
      toast.success(approve ? 'Leave saved and approved.' : 'Leave changed. Still waiting for approval.');
      onSaved();
    } catch (e: any) {
      const why = e.message || 'Could not save';
      setError(saved ? `The changes are saved, but it was not approved: ${why}` : why);
      setBusy(false);
    }
  };

  return (
    <Modal
      themed
      size="lg"
      title="Edit leave request"
      subtitle={`${a.employeeName} (${a.employeeCode})`}
      busy={busy}
      onClose={onClose}
      footer={
        <>
          <button type="button" className="btn" onClick={onClose} disabled={busy}>Cancel</button>
          <button type="button" className="btn" onClick={() => save()} disabled={busy || !preview || !preview.enough}>Save changes</button>
          <button type="button" className="btn pri" onClick={() => save(true)} disabled={busy || !preview || !preview.enough}>{busy ? 'Saving…' : `Save and ${verb}`}</button>
        </>
      }
    >
      <div className="lv-form">
        <div className="left">
          {error && <p role="alert" className="fail">{error}</p>}
          <SelectField label="Leave type" value={form.leaveTypeId} onChange={(v) => setForm({ ...form, leaveTypeId: v, variant: '', half: 'FULL' })}>
            {!type && <option value={String(a.leaveType.id)}>{a.leaveType.name}</option>}
            {types.map((t) => <option key={t.id} value={t.id}>{t.name}</option>)}
          </SelectField>
          <div>
            <p className="lab">Dates: pick the first day, then the last day</p>
            <DateRangeInput from={form.fromDate} to={form.toDate} onChange={(fromDate, toDate) => setForm((f) => ({ ...f, fromDate, toDate }))} />
          </div>
          {type?.variants?.length ? (
            <SelectField label={type.variantLabel || 'Choose one'} value={form.variant} onChange={(v) => setForm({ ...form, variant: v })}>
              <option value="">Choose…</option>
              {type.variants.map((v) => <option key={v.label} value={v.label}>{v.label} (up to {v.maxDays} days)</option>)}
            </SelectField>
          ) : null}
          {type?.eventWindowMonths ? <DateField label={type.eventLabel || 'Event date'} value={form.eventDate} onChange={(v) => setForm({ ...form, eventDate: v })} /> : null}
          {single && type?.allowHalfDay && (
            <SelectField label="Part of the day" value={form.half} onChange={(v) => setForm({ ...form, half: v })}>
              <option value="FULL">Full day</option>
              <option value="FIRST">First half</option>
              <option value="SECOND">Second half</option>
            </SelectField>
          )}
          <TextAreaField label="Reason" rows={2} maxLength={300} value={form.reason} onChange={(v) => setForm({ ...form, reason: v })} />
          {/* Files are saved as soon as they are added or removed, not with the Save buttons. */}
          {/* Only for types set to need a document, or where one is already attached. */}
          {(type?.requiresDocument || a.hasAttachment) && <LeaveDocumentsModal inline applicationId={a.id} title={a.employeeName} canManage={canManageDocuments} onChanged={onDocumentsChanged} />}
        </div>

        <div className="sum">
          <h3>What this will take</h3>
          {previewError && <p className="fail mt-3">{previewError}</p>}
          {!preview && !previewError && <p className="mt-3 text-sm text-gray-500">Counting the days…</p>}
          {preview && (
            <div className="mt-3 space-y-2 text-sm">
              <p className="text-3xl font-semibold">{preview.totalDays} <span className="text-base font-normal text-gray-500">day{preview.totalDays === 1 ? '' : 's'}</span></p>
              {preview.available !== null && <p className={preview.enough ? 'text-gray-600' : 'font-medium text-red-700'}>{preview.enough ? `Available balance: ${fmtDays(preview.available)} day(s).` : `Not enough balance: ${fmtDays(preview.available)} available.`}</p>}
              <ul className="max-h-48 overflow-auto">
                {preview.days.map((d) => (
                  <li key={d.date} className="flex justify-between gap-3 border-t border-gray-200 py-1"><span>{d.date}</span><span className="text-gray-500">{REASON_TEXT[d.reason]}</span></li>
                ))}
              </ul>
            </div>
          )}
        </div>
      </div>
    </Modal>
  );
}
