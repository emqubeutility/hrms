import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { useAuth } from '../../lib/auth';
import { useToast } from '../../lib/toast';
import { Employee, getEmployees } from '../../lib/api';
import { AttendanceRow, AttendanceStatus, editAttendance, getStatuses, getTeamAttendance, minutesText } from '../../lib/attendance-marking-api';
import { UserType } from '../../lib/user-types';
import Modal from '../../components/Modal';
import Pagination from '../../components/Pagination';
import { DateField, SelectField, TextField } from '../../components/Field';
import Select from '../../components/Select';
import DateInput from '../../components/DateInput';

const monthStart = (y: number, m: number) => `${y}-${String(m + 1).padStart(2, '0')}-01`;
const monthEnd = (y: number, m: number) => new Date(Date.UTC(y, m + 1, 0)).toISOString().slice(0, 10);
const MANAGER_STATUSES = ['PRESENT', 'ABSENT', 'NOT_FOUND_PRESENT'];
type SortKey = 'date' | 'employee' | 'status' | 'in' | 'out' | 'late' | 'worked' | 'approval';
const SORT_VALUE: Record<SortKey, (r: AttendanceRow) => string | number | null> = {
  date: (r) => r.date,
  employee: (r) => r.employeeName,
  status: (r) => r.statusName,
  in: (r) => r.inLocal,
  out: (r) => r.outLocal,
  late: (r) => r.lateMinutes || null,
  worked: (r) => r.workedMinutes,
  approval: (r) => (r.approved ? 1 : 0),
};

interface Target {
  employeeId: number;
  employeeName: string;
  date: string;
  inTime: string;
  outTime: string;
  statusCode: string;
  remarks: string;
  isNew: boolean;
  compOffEligible: boolean;
  /** Comp off was already given for this day: the box starts ticked, and un-ticking takes it back. */
  hadCompOff: boolean;
  /** The day's status as it is now, to know whether comp off can apply. */
  currentStatus: string;
}

/** Managers approve and correct their team's unapproved days. HR can correct any day or add a missing one. */
export default function TeamAttendancePage() {
  const { isAuthenticated, user } = useAuth();
  const isHr = user?.userTypeId === UserType.SystemAdmin || user?.userTypeId === UserType.HRAdmin;

  const [month, setMonth] = useState(() => { const d = new Date(); return { y: d.getFullYear(), m: d.getMonth() }; });
  const [rows, setRows] = useState<AttendanceRow[]>([]);
  const [statuses, setStatuses] = useState<AttendanceStatus[]>([]);
  const [filter, setFilter] = useState<'all' | 'pending'>('all');
  const [empFilter, setEmpFilter] = useState<string[]>([]);
  // More filters: status, a range of days in the month, and quick checks.
  const [statusFilter, setStatusFilter] = useState<string[]>([]);
  const [dayFrom, setDayFrom] = useState('');
  const [dayTo, setDayTo] = useState('');
  const [onlyLate, setOnlyLate] = useState(false);
  const [onlyMissingOut, setOnlyMissingOut] = useState(false);
  const [onlyCompOff, setOnlyCompOff] = useState(false);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const toast = useToast();
  /** Messages with real detail (counts, comp off) appear as toasts. */
  const setNotice = (m: string) => {
    if (m) toast.success(m);
  };
  const [edit, setEdit] = useState<Target | null>(null);
  const [saving, setSaving] = useState(false);
  const [empSearch, setEmpSearch] = useState('');
  const [emps, setEmps] = useState<Employee[]>([]);

  const load = useCallback(async () => {
    setLoading(true);
    setError('');
    try {
      setRows((await getTeamAttendance(monthStart(month.y, month.m), monthEnd(month.y, month.m))).data);
    } catch (e: any) {
      setError(e.message || 'Could not load attendance');
    } finally {
      setLoading(false);
    }
  }, [month]);

  useEffect(() => {
    if (!isAuthenticated) return;
    load();
  }, [isAuthenticated, load]);
  useEffect(() => {
    if (isAuthenticated) getStatuses().then((r) => setStatuses(r.data)).catch(() => {});
  }, [isAuthenticated]);

  // Employee picker for "Add a day" (HR only).
  useEffect(() => {
    if (!isAuthenticated || !isHr || !edit?.isNew) return;
    const t = setTimeout(() => getEmployees({ pageSize: 25, isActive: true, ...(empSearch.trim() ? { search: empSearch.trim() } : {}) }).then((r) => setEmps(r.data)).catch(() => setEmps([])), 300);
    return () => clearTimeout(t);
  }, [isAuthenticated, isHr, edit?.isNew, empSearch]);

  const shown = useMemo(() => {
    return rows.filter(
      (r) =>
        (filter === 'all' || !r.approved) &&
        (empFilter.length === 0 || empFilter.includes(String(r.employeeId))) &&
        (statusFilter.length === 0 || statusFilter.includes(r.statusCode)) &&
        (!dayFrom || r.date >= dayFrom) &&
        (!dayTo || r.date <= dayTo) &&
        (!onlyLate || r.lateMinutes > 0) &&
        (!onlyMissingOut || (!!r.inLocal && !r.outLocal)) &&
        (!onlyCompOff || r.hasCompOff),
    );
  }, [rows, filter, empFilter, statusFilter, dayFrom, dayTo, onlyLate, onlyMissingOut, onlyCompOff]);
  const filtersOn = empFilter.length > 0 || filter !== 'all' || statusFilter.length > 0 || !!dayFrom || !!dayTo || onlyLate || onlyMissingOut || onlyCompOff;
  const clearFilters = () => { setEmpFilter([]); setFilter('all'); setStatusFilter([]); setDayFrom(''); setDayTo(''); setOnlyLate(false); setOnlyMissingOut(false); setOnlyCompOff(false); };
  const pending = rows.filter((r) => !r.approved).length;
  // The people who have days this month, for the employee filter.
  const empOptions = useMemo(() => {
    const seen = new Map<number, { value: string; label: string }>();
    for (const r of rows) if (!seen.has(r.employeeId)) seen.set(r.employeeId, { value: String(r.employeeId), label: `${r.employeeName} (${r.employeeCode})` });
    return [...seen.values()].sort((a, b) => a.label.localeCompare(b.label));
  }, [rows]);

  // Sorting and paging happen here: the whole month is already loaded.
  const [sort, setSort] = useState<{ by: SortKey; order: 'asc' | 'desc' }>({ by: 'date', order: 'desc' });
  const [page, setPage] = useState(1);
  const [pageSize, setPageSize] = useState(25);
  const ordered = useMemo(() => {
    const value = SORT_VALUE[sort.by];
    const dir = sort.order === 'asc' ? 1 : -1;
    return [...shown].sort((a, b) => {
      const x = value(a), y = value(b);
      // Empty values go last in both directions.
      if (x === null || y === null) return x === y ? 0 : x === null ? 1 : -1;
      return (typeof x === 'number' ? x - (y as number) : String(x).localeCompare(String(y))) * dir || a.employeeName.localeCompare(b.employeeName);
    });
  }, [shown, sort]);
  useEffect(() => setPage(1), [filter, empFilter, statusFilter, dayFrom, dayTo, onlyLate, onlyMissingOut, onlyCompOff, month, sort]);
  const lastPage = Math.max(1, Math.ceil(ordered.length / pageSize));
  const visible = ordered.slice((Math.min(page, lastPage) - 1) * pageSize, Math.min(page, lastPage) * pageSize);
  // A function, not a component, so a header button keeps keyboard focus when the page re-renders.
  const sortHead = (by: SortKey, text: string) => (
    <th aria-sort={sort.by === by ? (sort.order === 'asc' ? 'ascending' : 'descending') : 'none'}>
      <button type="button" className={sort.by === by ? sort.order : ''} onClick={() => setSort({ by, order: sort.by === by && sort.order === 'asc' ? 'desc' : 'asc' })}>{text}</button>
    </th>
  );
  const sorted = (by: SortKey) => (sort.by === by ? 'sorted' : '');

  const label = new Date(Date.UTC(month.y, month.m, 1)).toLocaleDateString(undefined, { month: 'long', year: 'numeric', timeZone: 'UTC' });
  const shiftMonth = (d: number) => setMonth((p) => { const n = new Date(Date.UTC(p.y, p.m + d, 1)); return { y: n.getUTCFullYear(), m: n.getUTCMonth() }; });

  const open = (r: AttendanceRow) => { setError(''); setEdit({ employeeId: r.employeeId, employeeName: `${r.employeeName} (${r.employeeCode})`, date: r.date, inTime: r.inLocal ?? '', outTime: r.outLocal ?? '', statusCode: '', remarks: '', isNew: false, compOffEligible: r.hasCompOff, hadCompOff: r.hasCompOff, currentStatus: r.statusCode }); };
  const openNew = () => { setError(''); setEmpSearch(''); setEdit({ employeeId: 0, employeeName: '', date: new Date().toISOString().slice(0, 10), inTime: '', outTime: '', statusCode: '', remarks: '', isNew: true, compOffEligible: false, hadCompOff: false, currentStatus: '' }); };

  // Approving opens the same popup as Edit, so the manager can check the times and comp off before confirming.
  const approve = (r: AttendanceRow) => open(r);

  const save = async () => {
    if (!edit) return;
    if (!edit.employeeId) return setError('Choose an employee');
    setSaving(true);
    setError('');
    try {
      const original = rows.find((r) => r.employeeId === edit.employeeId && r.date === edit.date);
      const result = await editAttendance(edit.employeeId, edit.date, {
        // Only send times that were changed, so a plain status change keeps the punches.
        ...(edit.inTime && edit.inTime !== (original?.inLocal ?? '') ? { inTime: edit.inTime } : {}),
        ...(edit.outTime && edit.outTime !== (original?.outLocal ?? '') ? { outTime: edit.outTime } : {}),
        ...(edit.isNew && edit.inTime ? { inTime: edit.inTime } : {}),
        ...(edit.isNew && edit.outTime ? { outTime: edit.outTime } : {}),
        ...(edit.statusCode ? { statusCode: edit.statusCode } : {}),
        ...(edit.remarks.trim() ? { remarks: edit.remarks.trim() } : {}),
        // Only send the box when it can apply: ticked to give it, un-ticked to take back one that was given.
        ...(compOffApplies ? { compOffEligible: edit.compOffEligible } : {}),
      });
      setNotice(result.data.compOffGranted ? 'Attendance saved and approved. Comp off credited.' : result.data.compOffRemoved ? 'Attendance saved. Comp off removed.' : 'Attendance saved and approved');
      setEdit(null);
      await load();
    } catch (e: any) {
      setError(e.message || 'Could not save');
    } finally {
      setSaving(false);
    }
  };

  // Comp off applies to a day worked on a holiday or weekly off, or to a day that already has one (so it can be taken back).
  const compOffApplies = !!edit && (edit.hadCompOff || ['WORKED_ON_HOLIDAY', 'WORKED_ON_WEEKLY_OFF'].includes(edit.statusCode || edit.currentStatus));
  const allowed = statuses.filter((s) => s.isActive && (isHr || MANAGER_STATUSES.includes(s.code)));

  return (
    <div className="el team">
      <div className="el-head">
        <div>
          <h2>Team attendance</h2>
          <p>{isHr ? 'Everyone in your branches. HR can correct any day or add a missing one.' : 'The people who report to you. You can approve or correct days that are not approved yet.'}</p>
        </div>
        {isHr && <button type="button" className="add" onClick={openNew}>+ Add or correct a day</button>}
      </div>

      {error && !edit && <p role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{error}</p>}

      <section className="panel">
        <div role="tablist" className="tabs">
          <button type="button" role="tab" aria-selected={filter === 'all'} onClick={() => setFilter('all')}>All days</button>
          <button type="button" role="tab" aria-selected={filter === 'pending'} onClick={() => setFilter('pending')}>Pending approval<em>{pending}</em></button>
          <div className="month">
            <button type="button" onClick={() => shiftMonth(-1)} aria-label="Previous month">‹</button>
            <b>{label}</b>
            <button type="button" onClick={() => shiftMonth(1)} aria-label="Next month">›</button>
          </div>
        </div>

        <div className="tools">
          <Select multiple aria-label="Employees" options={empOptions} values={empFilter} onValuesChange={setEmpFilter} placeholder="All employees" allText="All employees" noun="employees" className="filter" />
          <Select multiple aria-label="Status" options={statuses.filter((x) => x.isActive).map((x) => ({ value: x.code, label: x.name }))} values={statusFilter} onValuesChange={setStatusFilter} placeholder="Any status" allText="Any status" noun="statuses" className="filter" />
          <DateInput aria-label="From day" placeholder="From day" min={monthStart(month.y, month.m)} max={monthEnd(month.y, month.m)} value={dayFrom} onChange={setDayFrom} className="filter day" />
          <DateInput aria-label="To day" placeholder="To day" min={dayFrom || monthStart(month.y, month.m)} max={monthEnd(month.y, month.m)} value={dayTo} onChange={setDayTo} className="filter day" />
          {([['Late', onlyLate, setOnlyLate], ['Missing OUT', onlyMissingOut, setOnlyMissingOut], ['Comp off given', onlyCompOff, setOnlyCompOff]] as const).map(([text, on, set]) => (
            <button key={text} type="button" className="cols" aria-pressed={on} onClick={() => set(!on)}>{text}</button>
          ))}
          {filtersOn && <button type="button" className="clear" onClick={clearFilters}>Clear filters</button>}
        </div>

        <div className="scroll">
          <table aria-busy={loading}>
            <thead>
              <tr>
                {sortHead('employee', 'Employee')}
                {sortHead('date', 'Date')}
                {sortHead('status', 'Status')}
                {sortHead('in', 'In')}
                {sortHead('out', 'Out')}
                {sortHead('late', 'Late')}
                {sortHead('worked', 'Worked')}
                {sortHead('approval', 'Approval')}
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              {!loading && visible.map((r) => (
                <tr key={r.id}>
                  <td className={sorted('employee')}>
                    <div className="who">
                      <span className="av" aria-hidden="true">{r.employeeName.split(/\s+/).map((w) => w[0]).slice(0, 2).join('').toUpperCase()}</span>
                      <div>
                        <b>{r.employeeName}</b>
                        <small className="code">{r.employeeCode}</small>
                      </div>
                    </div>
                  </td>
                  <td data-label="Date" className={`nowrap ${sorted('date')}`}>{new Date(`${r.date}T00:00:00Z`).toLocaleDateString('en-GB', { weekday: 'short', day: '2-digit', month: 'short', timeZone: 'UTC' })}</td>
                  <td data-label="Status" className={`nowrap ${sorted('status')}`}>
                    <span className="status" style={{ '--c': r.statusColor } as React.CSSProperties}>{r.statusName}</span>
                  </td>
                  <td data-label="In" className={sorted('in')}>{r.inLocal ?? <span className="none">—</span>}</td>
                  <td data-label="Out" className={sorted('out')}>{r.outLocal ?? <span className="none">—</span>}</td>
                  <td data-label="Late" className={`nowrap ${sorted('late')}`}>{r.lateMinutes ? <span className="pill warn">{r.lateMinutes} min</span> : <span className="none">—</span>}</td>
                  <td data-label="Worked" className={`nowrap ${sorted('worked')}`}>{minutesText(r.workedMinutes)}</td>
                  <td data-label="Approval" className={sorted('approval')}><span className={`pill ${r.approved ? '' : 'warn'}`}>{r.approved ? 'Approved' : 'Pending'}</span></td>
                  <td>
                    <div className="acts">
                      {!r.approved && <button type="button" className="view solid" onClick={() => approve(r)}>Approve</button>}
                      {(isHr || !r.approved) && <button type="button" className="view" onClick={() => open(r)}>Edit</button>}
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        {(loading || ordered.length === 0) && (
          <div className="empty">{loading ? 'Loading...' : filtersOn ? 'Nothing matches these filters.' : 'No attendance this month.'}</div>
        )}
        <Pagination page={Math.min(page, lastPage)} pageSize={pageSize} total={ordered.length} pageSizes={[25, 50, 100]} onPageChange={setPage} onPageSizeChange={(n) => { setPageSize(n); setPage(1); }} />
      </section>

      {edit && (
        <Modal
          themed
          title={edit.isNew ? 'Add or correct a day' : `Edit ${edit.date}`}
          subtitle={edit.isNew ? undefined : edit.employeeName}
          busy={saving}
          onClose={() => setEdit(null)}
          footer={
            <>
              <button type="button" className="btn" onClick={() => setEdit(null)}>Cancel</button>
              <button type="button" className="btn pri" onClick={save} disabled={saving}>{saving ? 'Saving…' : 'Save and approve'}</button>
            </>
          }
        >
          <div className="fields">
            {edit.isNew && (
              <>
                <TextField label="Find employee" type="search" value={empSearch} onChange={setEmpSearch} />
                <SelectField label="Employee" value={String(edit.employeeId || '')} onChange={(v) => setEdit({ ...edit, employeeId: Number(v) })}>
                  <option value="">Select…</option>
                  {emps.map((e) => <option key={e.id} value={e.id}>{[e.profile?.name, e.profile?.lastName].filter(Boolean).join(' ')} ({e.employeeCode})</option>)}
                </SelectField>
                <DateField className="full" label="Date" value={edit.date} onChange={(v) => setEdit({ ...edit, date: v })} />
              </>
            )}
            <TextField label="IN time" type="time" value={edit.inTime} onChange={(v) => setEdit({ ...edit, inTime: v })} />
            <TextField label="OUT time" type="time" value={edit.outTime} onChange={(v) => setEdit({ ...edit, outTime: v })} hint="Times are in the employee's own timezone." />
            <SelectField className="full" label="Status" value={edit.statusCode} onChange={(v) => setEdit({ ...edit, statusCode: v })}>
              <option value="">Work it out from the times</option>
              {allowed.map((s) => <option key={s.code} value={s.code}>{s.name}</option>)}
            </SelectField>
            <TextField className="full" label="Remarks" maxLength={150} value={edit.remarks} onChange={(v) => setEdit({ ...edit, remarks: v })} />
            <label className="switch full">
              <input type="checkbox" disabled={!compOffApplies} checked={compOffApplies && edit.compOffEligible} onChange={(e) => setEdit({ ...edit, compOffEligible: e.target.checked })} />
              <span>
                <b>Eligible for comp off</b>
                <small className="block text-gray-500">
                  {edit.hadCompOff
                    ? 'Comp off was given for this day. Un-tick it and save to take it back (only if it has not been used).'
                    : compOffApplies
                      ? 'Credited the moment you approve.'
                      : 'Only for a day worked on a holiday or weekly off. Set the status to "Worked on holiday" or "Worked on weekly off" first.'}
                </small>
              </span>
            </label>
            {error && <p role="alert" className="fail full">{error}</p>}
          </div>
        </Modal>
      )}
    </div>
  );
}
