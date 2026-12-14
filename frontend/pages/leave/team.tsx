import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { useAuth } from '../../lib/auth';
import Select from '../../components/Select';
import Modal from '../../components/Modal';
import DateInput from '../../components/DateInput';
import { TextAreaField } from '../../components/Field';
import { LEAVE_STATUS_LABEL, LeaveApplication, decideLeave, getLeaveCalendar, getTeamLeave } from '../../lib/leave-api';
import EditLeaveModal from '../../components/leave/EditLeaveModal';
import LeaveDocumentsModal from '../../components/leave/LeaveDocumentsModal';
import Pagination from '../../components/Pagination';
import { usePagedRows } from '../../lib/usePagedRows';

type Tab = 'waiting' | 'calendar';

const monthStart = (y: number, m: number) => `${y}-${String(m + 1).padStart(2, '0')}-01`;
const monthEnd = (y: number, m: number) => new Date(Date.UTC(y, m + 1, 0)).toISOString().slice(0, 10);

const nice = (d: string) => new Date(`${d}T00:00:00Z`).toLocaleDateString('en-GB', { weekday: 'short', day: 'numeric', month: 'short', year: 'numeric', timeZone: 'UTC' });
const span = (a: LeaveApplication) => (a.toDate !== a.fromDate ? `${nice(a.fromDate)} to ${nice(a.toDate)}` : a.halfDayPart ? `${nice(a.fromDate)}, ${a.halfDayPart === 'FIRST' ? 'first' : 'second'} half` : nice(a.fromDate));
const initials = (name: string) => name.split(' ').filter(Boolean).slice(0, 2).map((n) => n[0]).join('').toUpperCase();
type SortKey = 'employee' | 'type' | 'dates' | 'days' | 'status' | 'applied';
const SORT_VALUE: Record<SortKey, (a: LeaveApplication) => string | number> = {
  employee: (a) => a.employeeName,
  type: (a) => a.leaveType.name,
  dates: (a) => a.fromDate,
  days: (a) => Number(a.totalDays),
  status: (a) => a.status,
  applied: (a) => a.createdAt,
};
const NO_FILTERS = { search: '', type: '', status: '', from: '', to: '' };

/** Managers and HR: leave waiting for a decision, and who is off this month. */
export default function TeamLeavePage() {
  const { isAuthenticated, user } = useAuth();
  // HR confirms a leave after the manager has approved it; the manager's own approval is the first step.
  const isHr = !!user && [3, 4].includes(user.userTypeId);
  const [tab, setTab] = useState<Tab>('waiting');
  // Leave whose documents are open in the popup (id of the leave application, and a label for the title).
  const [docsFor, setDocsFor] = useState<{ id: number; label: string } | null>(null);
  const [waiting, setWaiting] = useState<LeaveApplication[]>([]);
  const [find, setFind] = useState(NO_FILTERS);
  const [order, setOrder] = useState<{ by: SortKey; dir: number }>({ by: 'dates', dir: 1 });
  const [picked, setPicked] = useState<number[]>([]);
  // The bulk decision waiting for confirmation, its shared note, and what the server refused.
  const [bulk, setBulk] = useState<'approve' | 'reject' | null>(null);
  const [bulkNote, setBulkNote] = useState('');
  const [bulkBusy, setBulkBusy] = useState(false);
  const [failed, setFailed] = useState<string[]>([]);
  const [month, setMonth] = useState(() => { const d = new Date(); return { y: d.getFullYear(), m: d.getMonth() }; });
  const [cal, setCal] = useState<LeaveApplication[]>([]);
  // Filters for Who is off.
  const [offEmp, setOffEmp] = useState<string[]>([]);
  const [offTypes, setOffTypes] = useState<string[]>([]);
  const [offStatus, setOffStatus] = useState<string[]>([]);
  const [offToday, setOffToday] = useState(false);
  const [editing, setEditing] = useState<LeaveApplication | null>(null);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(0);
  const [sort, setSort] = useState<{ by: SortKey; dir: number }>({ by: 'dates', dir: 1 });

  const loadWaiting = useCallback(async () => {
    try {
      setWaiting((await getTeamLeave('PENDING')).data);
    } catch (e: any) {
      setError(e.message || 'Could not load leave');
    }
  }, []);
  const loadCal = useCallback(async () => {
    try {
      setCal((await getLeaveCalendar(monthStart(month.y, month.m), monthEnd(month.y, month.m), 'team')).data);
    } catch (e: any) {
      setError(e.message || 'Could not load the calendar');
    }
  }, [month]);

  useEffect(() => {
    if (isAuthenticated) loadWaiting();
  }, [isAuthenticated, loadWaiting]);
  useEffect(() => {
    if (isAuthenticated && tab === 'calendar') loadCal();
  }, [isAuthenticated, tab, loadCal]);

  const decide = async (a: LeaveApplication, approve: boolean) => {
    setError('');
    setBusy(a.id);
    try {
      await decideLeave(a.id, approve);
      await loadWaiting();
    } catch (e: any) {
      setError(e.message || 'Could not save the decision');
    } finally {
      setBusy(0);
    }
  };

  // The local date, not the UTC one.
  const todayIso = new Date().toLocaleDateString('en-CA');
  const typeOptions = useMemo(() => {
    const seen = new Map<string, string>();
    for (const a of cal) seen.set(String(a.leaveType.id), a.leaveType.name);
    return [...seen.entries()].map(([value, label]) => ({ value, label })).sort((a, b) => a.label.localeCompare(b.label));
  }, [cal]);
  const empOptions = useMemo(() => {
    const seen = new Map<number, { value: string; label: string }>();
    for (const a of cal) if (!seen.has(a.employeeId)) seen.set(a.employeeId, { value: String(a.employeeId), label: `${a.employeeName} (${a.employeeCode})` });
    return [...seen.values()].sort((a, b) => a.label.localeCompare(b.label));
  }, [cal]);
  const offShown = useMemo(() => {
    return cal.filter(
      (a) =>
        (offEmp.length === 0 || offEmp.includes(String(a.employeeId))) &&
        (offTypes.length === 0 || offTypes.includes(String(a.leaveType.id))) &&
        (offStatus.length === 0 || offStatus.includes(a.status)) &&
        (!offToday || (a.fromDate <= todayIso && a.toDate >= todayIso)),
    );
  }, [cal, offEmp, offTypes, offStatus, offToday, todayIso]);
  const offFiltersOn = offEmp.length > 0 || offTypes.length > 0 || offStatus.length > 0 || offToday;
  const clearOff = () => { setOffEmp([]); setOffTypes([]); setOffStatus([]); setOffToday(false); };

  // Manager approval is step one; only HR can confirm it. Rejecting stays open to both, as before.
  const canApprove = (a: LeaveApplication) => a.status === 'PENDING' || isHr;
  const term = find.search.trim().toLowerCase();
  const by = SORT_VALUE[order.by];
  const waitingShown = waiting
    .filter((a) => (!term || `${a.employeeName} ${a.employeeCode}`.toLowerCase().includes(term)) && (!find.type || String(a.leaveType.id) === find.type) && (!find.status || a.status === find.status) && (!find.from || a.toDate >= find.from) && (!find.to || a.fromDate <= find.to))
    .sort((x, y) => {
      const i = by(x), j = by(y);
      return (typeof i === 'number' ? i - (j as number) : i.localeCompare(String(j))) * order.dir;
    });
  const waitingPaged = usePagedRows(waitingShown);
  const waitingFiltered = Object.values(find).some(Boolean);
  const waitingTypes = [...new Map(waiting.map((a) => [a.leaveType.id, a.leaveType.name])).entries()].sort((a, b) => a[1].localeCompare(b[1]));
  // Only rows that are still shown count as ticked, so a filter can never hide part of a bulk action.
  const chosen = waitingShown.filter((a) => picked.includes(a.id));
  const approvable = chosen.filter(canApprove);
  const bulkRows = bulk === 'approve' ? approvable : chosen;
  const allTicked = waitingShown.length > 0 && chosen.length === waitingShown.length;
  const setFilter = (next: Partial<typeof NO_FILTERS>) => { setFind({ ...find, ...next }); waitingPaged.pagination.onPageChange(1); };
  const head = (key: SortKey, text: string) => (
    <th aria-sort={order.by === key ? (order.dir > 0 ? 'ascending' : 'descending') : 'none'}>
      <button type="button" className={order.by === key ? (order.dir > 0 ? 'asc' : 'desc') : ''} onClick={() => setOrder({ by: key, dir: order.by === key ? -order.dir : 1 })}>{text}</button>
    </th>
  );

  /** One request at a time, so each gets the server's usual checks and one refusal does not stop the rest. */
  const runBulk = async () => {
    const approve = bulk === 'approve';
    setBulkBusy(true);
    setError('');
    setFailed([]);
    const problems: string[] = [];
    for (const a of bulkRows) {
      try {
        await decideLeave(a.id, approve, bulkNote.trim() || undefined);
      } catch (e: any) {
        problems.push(`${a.employeeName}, ${span(a)}: ${e.message || 'could not save'}`);
      }
    }
    setFailed(problems);
    setPicked([]);
    setBulk(null);
    setBulkNote('');
    await loadWaiting();
    setBulkBusy(false);
  };

  const value = SORT_VALUE[sort.by];
  const offOrdered = [...offShown].sort((x, y) => {
    const i = value(x), j = value(y);
    return (typeof i === 'number' ? i - (j as number) : i.localeCompare(String(j))) * sort.dir;
  });
  const offPaged = usePagedRows(offOrdered);
  const sortHead = (by: SortKey, text: string) => (
    <th aria-sort={sort.by === by ? (sort.dir > 0 ? 'ascending' : 'descending') : 'none'}>
      <button type="button" className={sort.by === by ? (sort.dir > 0 ? 'asc' : 'desc') : ''} onClick={() => setSort({ by, dir: sort.by === by ? -sort.dir : 1 })}>{text}</button>
    </th>
  );
  const sorted = (by: SortKey) => (sort.by === by ? 'sorted' : '');
  const who = (a: LeaveApplication) => (
    <div className="who">
      <span className="av" aria-hidden="true">{initials(a.employeeName)}</span>
      <div>
        <b>{a.employeeName}</b>
        <small className="code">{a.employeeCode}</small>
      </div>
    </div>
  );

  const label = new Date(Date.UTC(month.y, month.m, 1)).toLocaleDateString(undefined, { month: 'long', year: 'numeric', timeZone: 'UTC' });
  const shift = (d: number) => setMonth((p) => { const n = new Date(Date.UTC(p.y, p.m + d, 1)); return { y: n.getUTCFullYear(), m: n.getUTCMonth() }; });

  return (
    <div className="el team lv">
      <div className="el-head">
        <div>
          <h2>Team leave</h2>
          <p>Approving takes the days from the balance and marks the days on attendance. The days are counted again when you approve.</p>
        </div>
      </div>

      <div role="tablist" className="tabs">
        {([['waiting', 'Waiting for approval'], ['calendar', 'Who is off']] as const).map(([k, l]) => (
          <button key={k} type="button" role="tab" aria-selected={tab === k} onClick={() => setTab(k)}>{l}{k === 'waiting' && <em>{waiting.length}</em>}</button>
        ))}
        {tab === 'calendar' && (
          <div className="month">
            <button type="button" onClick={() => shift(-1)} aria-label="Previous month">‹</button>
            <b>{label}</b>
            <button type="button" onClick={() => shift(1)} aria-label="Next month">›</button>
          </div>
        )}
      </div>

      {error && <p role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{error}</p>}

      {failed.length > 0 && (
        <div role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">
          <b>{failed.length} not saved:</b>
          <ul>{failed.map((f) => <li key={f}>{f}</li>)}</ul>
        </div>
      )}

      {tab === 'waiting' && (
        <section className="panel">
          <div className="tools">
            <input type="search" aria-label="Search employee" placeholder="Search employee" value={find.search} onChange={(e) => setFilter({ search: e.target.value })} />
            <Select aria-label="Leave type" className="filter" value={find.type} onChange={(e) => setFilter({ type: e.target.value })}>
              <option value="">All leave types</option>
              {waitingTypes.map(([id, name]) => <option key={id} value={id}>{name}</option>)}
            </Select>
            <Select aria-label="Status" className="filter" value={find.status} onChange={(e) => setFilter({ status: e.target.value })}>
              <option value="">Any status</option>
              <option value="PENDING">{LEAVE_STATUS_LABEL.PENDING}</option>
              <option value="MANAGER_APPROVED">{LEAVE_STATUS_LABEL.MANAGER_APPROVED}</option>
            </Select>
            <DateInput aria-label="Leave from" placeholder="Leave from" className="filter day" value={find.from} max={find.to || undefined} onChange={(v) => setFilter({ from: v })} />
            <DateInput aria-label="Leave to" placeholder="Leave to" className="filter day" value={find.to} min={find.from || undefined} onChange={(v) => setFilter({ to: v })} />
            {waitingFiltered && <button type="button" className="clear" onClick={() => setFilter(NO_FILTERS)}>Clear filters</button>}
          </div>

          {chosen.length > 0 && (
            <div className="bulk">
              <b>{chosen.length} selected</b>
              <button type="button" className="view solid" disabled={!approvable.length} onClick={() => setBulk('approve')}>Approve ({approvable.length})</button>
              <button type="button" className="view" onClick={() => setBulk('reject')}>Reject ({chosen.length})</button>
              <button type="button" className="clear" onClick={() => setPicked([])}>Clear selection</button>
            </div>
          )}

          <div className="scroll">
            <table className="dense">
              <thead>
                <tr>
                  <th className="tick"><input type="checkbox" aria-label="Select all shown" checked={allTicked} disabled={!waitingShown.length} onChange={() => setPicked(allTicked ? [] : waitingShown.map((a) => a.id))} /></th>
                  {head('employee', 'Employee')}
                  {head('type', 'Leave')}
                  {head('dates', 'Dates')}
                  {head('days', 'Days')}
                  {head('status', 'Status')}
                  {head('applied', 'Applied')}
                  <th>Reason</th>
                  <th>Action</th>
                </tr>
              </thead>
              <tbody>
                {waitingPaged.pageRows.map((a) => (
                  <tr key={a.id}>
                    <td className="tick"><input type="checkbox" aria-label={`Select ${a.employeeName}`} checked={picked.includes(a.id)} onChange={(e) => setPicked(e.target.checked ? [...picked, a.id] : picked.filter((x) => x !== a.id))} /></td>
                    <td>{who(a)}</td>
                    <td data-label="Leave">{a.leaveType.name}{a.variant ? ` · ${a.variant}` : ''}</td>
                    <td data-label="Dates">{span(a)}</td>
                    <td data-label="Days">{a.totalDays}{a.sandwichDays > 0 && <small>{a.sandwichDays} sandwich</small>}</td>
                    <td data-label="Status"><span className="pill warn">{LEAVE_STATUS_LABEL[a.status]}</span></td>
                    <td data-label="Applied" className="nowrap">{a.createdAt ? nice(a.createdAt.slice(0, 10)) : ''}</td>
                    <td data-label="Reason" className="reason">
                      {a.reason || <span className="none">—</span>}
                      {a.hasAttachment && <button type="button" className="clear" onClick={() => setDocsFor({ id: a.id, label: `${a.employeeName}, ${a.leaveType.name}` })}>Documents ({a.attachments.length})</button>}
                      {docsFor?.id === a.id && <LeaveDocumentsModal applicationId={a.id} title={docsFor.label} canManage={false} onClose={() => setDocsFor(null)} />}
                    </td>
                    <td>
                      <div className="acts">
                        {canApprove(a) && <button type="button" className="view" disabled={!!busy || bulkBusy} onClick={() => setEditing(a)}>Edit</button>}
                        {canApprove(a) ? (
                          <button type="button" className="view solid" disabled={!!busy || bulkBusy} onClick={() => decide(a, true)}>{busy === a.id ? 'Saving…' : a.status === 'MANAGER_APPROVED' ? 'Confirm' : 'Approve'}</button>
                        ) : (
                          <span className="none">Waiting for HR</span>
                        )}
                        <button type="button" className="view" disabled={!!busy || bulkBusy} onClick={() => decide(a, false)}>Reject</button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          {waitingShown.length === 0 && <div className="empty">{waitingFiltered ? 'Nothing matches these filters.' : 'Nothing is waiting for you.'}</div>}
          {waitingShown.length > 0 && <Pagination {...waitingPaged.pagination} />}
        </section>
      )}

      {editing && <EditLeaveModal application={editing} canManageDocuments={isHr} onDocumentsChanged={loadWaiting} onClose={() => setEditing(null)} onSaved={() => { setEditing(null); loadWaiting(); }} />}

      {bulk && (
        <Modal
          themed
          size="sm"
          title={`${bulk === 'approve' ? 'Approve' : 'Reject'} ${bulkRows.length} request${bulkRows.length === 1 ? '' : 's'}?`}
          subtitle={`${bulkRows.reduce((n, a) => n + Number(a.totalDays), 0)} days of leave in total`}
          busy={bulkBusy}
          onClose={() => setBulk(null)}
          footer={
            <>
              <button type="button" className="btn" disabled={bulkBusy} onClick={() => setBulk(null)}>Cancel</button>
              <button type="button" className="btn pri" disabled={bulkBusy || !bulkRows.length} onClick={runBulk}>{bulkBusy ? 'Saving…' : bulk === 'approve' ? 'Approve all' : 'Reject all'}</button>
            </>
          }
        >
          <ul className="bulk-list">{bulkRows.map((a) => <li key={a.id}><b>{a.employeeName}</b> · {a.leaveType.name} · {span(a)}</li>)}</ul>
          <TextAreaField label="Note for all (optional)" rows={2} maxLength={300} value={bulkNote} onChange={setBulkNote} />
        </Modal>
      )}


      {tab === 'calendar' && (
        <section className="panel">
          <div className="tools">
            <Select multiple aria-label="Employees" options={empOptions} values={offEmp} onValuesChange={setOffEmp} placeholder="All employees" allText="All employees" noun="employees" className="filter" />
            <Select multiple aria-label="Leave type" options={typeOptions} values={offTypes} onValuesChange={setOffTypes} placeholder="Any leave type" allText="Any leave type" noun="leave types" className="filter" />
            <Select multiple aria-label="Status" options={[{ value: 'APPROVED', label: 'Approved' }, { value: 'PENDING', label: 'Waiting' }]} values={offStatus} onValuesChange={setOffStatus} placeholder="Any status" allText="Any status" noun="statuses" className="filter" />
            <button type="button" className="cols" aria-pressed={offToday} onClick={() => setOffToday(!offToday)}>Off today</button>
            {offFiltersOn && <button type="button" className="clear" onClick={clearOff}>Clear filters</button>}
          </div>
          <div className="scroll">
            <table className="noact">
              <thead>
                <tr>
                  {sortHead('employee', 'Employee')}
                  {sortHead('type', 'Leave')}
                  {sortHead('dates', 'Dates')}
                  {sortHead('days', 'Days')}
                  {sortHead('status', 'Status')}
                </tr>
              </thead>
              <tbody>
                {offPaged.pageRows.map((a) => (
                  <tr key={a.id}>
                    <td className={sorted('employee')}>{who(a)}</td>
                    <td data-label="Leave" className={sorted('type')}>{a.leaveType.name}</td>
                    <td data-label="Dates" className={sorted('dates')}>{span(a)}</td>
                    <td data-label="Days" className={sorted('days')}>{a.totalDays}</td>
                    <td data-label="Status" className={`nowrap ${sorted('status')}`}><span className={`pill ${a.status === 'APPROVED' ? '' : 'warn'}`}>{a.status === 'APPROVED' ? 'Approved' : 'Waiting'}</span></td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          {offShown.length === 0 && <div className="empty">{offFiltersOn ? 'Nothing matches these filters.' : 'Nobody is on leave this month.'}</div>}
          {offShown.length > 0 && <Pagination {...offPaged.pagination} />}
        </section>
      )}
    </div>
  );
}
