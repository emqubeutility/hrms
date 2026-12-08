import React, { useCallback, useEffect, useState } from 'react';
import Modal from '../Modal';
import { LEAVE_STATUS_LABEL, LeaveApplication, decideLeave, fmtDays, getMyLeave, getTeamLeave } from '../../lib/leave-api';
import { Avatar, Card, CardLink, Empty, Failed, Icon, Skeleton, shortDate } from './ui';

const FILTERS = [
  { key: 'open', label: 'Pending', match: ['PENDING', 'MANAGER_APPROVED'] },
  { key: 'APPROVED', label: 'Approved', match: ['APPROVED'] },
  { key: 'REJECTED', label: 'Rejected', match: ['REJECTED'] },
  { key: 'all', label: 'All', match: null },
] as const;

const BADGE: Record<LeaveApplication['status'], string> = {
  PENDING: 'bg-amber-50 text-amber-700 ring-amber-200',
  MANAGER_APPROVED: 'bg-blue-50 text-blue-700 ring-blue-200',
  APPROVED: 'bg-green-50 text-green-700 ring-green-200',
  REJECTED: 'bg-red-50 text-red-700 ring-red-200',
  CANCELLED: 'bg-gray-50 text-gray-600 ring-gray-200',
};

type SortKey = 'employeeName' | 'fromDate' | 'totalDays' | 'createdAt';
const ROWS = 6;

/**
 * The latest leave requests. With `team`, the people the viewer looks after, with approve and reject;
 * otherwise the viewer's own requests. The server decides who may approve what.
 */
export default function LeaveRequests({ team, isHr, myEmployeeId, onDecided }: { team: boolean; isHr: boolean; myEmployeeId: number | null; onDecided: () => void }) {
  const [rows, setRows] = useState<LeaveApplication[] | null>(null);
  const [failed, setFailed] = useState(false);
  const [search, setSearch] = useState('');
  const [filter, setFilter] = useState<(typeof FILTERS)[number]['key']>(team ? 'open' : 'all');
  const [sort, setSort] = useState<{ key: SortKey; asc: boolean }>({ key: 'createdAt', asc: false });
  const [ask, setAsk] = useState<{ row: LeaveApplication; approve: boolean } | null>(null);
  const [note, setNote] = useState('');
  const [busy, setBusy] = useState(false);

  const load = useCallback(() => {
    setFailed(false);
    (team ? getTeamLeave() : getMyLeave())
      .then((r) => setRows(r.data))
      .catch(() => setFailed(true));
  }, [team]);
  useEffect(load, [load]);

  const match = FILTERS.find((f) => f.key === filter)!.match as readonly string[] | null;
  const term = search.trim().toLowerCase();
  const found = (rows ?? [])
    .filter((r) => (!match || match.includes(r.status)) && (!term || `${r.employeeName} ${r.employeeCode} ${r.leaveType.name} ${r.department ?? ''}`.toLowerCase().includes(term)))
    .sort((a, b) => {
      const x = a[sort.key];
      const y = b[sort.key];
      const diff = typeof x === 'number' ? x - (y as number) : String(x).localeCompare(String(y));
      return sort.asc ? diff : -diff;
    });

  const mayDecide = (r: LeaveApplication) => team && r.employeeId !== myEmployeeId && (r.status === 'PENDING' || r.status === 'MANAGER_APPROVED');
  const mayApprove = (r: LeaveApplication) => mayDecide(r) && (r.status === 'PENDING' || isHr);

  const confirm = async () => {
    if (!ask) return;
    setBusy(true);
    try {
      await decideLeave(ask.row.id, ask.approve, note.trim() || undefined); // success and errors are shown by the toast
      setAsk(null);
      onDecided();
    } catch {
      /* the reason is already on screen */
    } finally {
      setBusy(false);
      load();
    }
  };

  const th = (label: string, key?: SortKey, extra = '') => (
    <th className={`px-3 py-2 font-medium ${extra}`} aria-sort={key && sort.key === key ? (sort.asc ? 'ascending' : 'descending') : undefined}>
      {key ? (
        <button type="button" onClick={() => setSort((s) => ({ key, asc: s.key === key ? !s.asc : key === 'employeeName' }))} className="inline-flex items-center gap-1 uppercase hover:text-gray-900">
          {label}
          <span aria-hidden="true">{sort.key === key ? (sort.asc ? '↑' : '↓') : ''}</span>
        </button>
      ) : (
        label
      )}
    </th>
  );

  return (
    <Card title={team ? 'Leave requests' : 'My leave requests'} action={<CardLink href={team ? '/leave/team' : '/leave/my'}>View all requests</CardLink>}>
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <div className="flex rounded-lg bg-gray-100 p-0.5" role="group" aria-label="Filter by status">
          {FILTERS.map((f) => (
            <button key={f.key} type="button" aria-pressed={filter === f.key} onClick={() => setFilter(f.key)} className={`rounded-md px-2.5 py-1 text-xs font-medium transition ${filter === f.key ? 'bg-white text-gray-900 shadow-sm' : 'text-gray-500 hover:text-gray-900'}`}>
              {f.label}
            </button>
          ))}
        </div>
        <label className="flex w-full items-center gap-2 rounded-lg border border-gray-200 px-2.5 py-1.5 text-gray-400 focus-within:border-blue-400 sm:w-56">
          <Icon name="search" className="h-4 w-4 shrink-0" />
          <input value={search} onChange={(e) => setSearch(e.target.value)} placeholder="Search requests" aria-label="Search leave requests" className="w-full bg-transparent text-xs text-gray-900 outline-none" />
        </label>
      </div>

      {failed ? (
        <Failed onRetry={load} />
      ) : rows === null ? (
        <Skeleton rows={4} />
      ) : found.length === 0 ? (
        <Empty>{term ? 'No request matches your search.' : filter === 'open' ? 'Nothing is waiting for a decision.' : 'No leave requests yet.'}</Empty>
      ) : (
        <>
          {/* Table on wide screens; the same rows stack as blocks on narrow ones. */}
          <div className="overflow-x-auto">
            <table className="w-full text-left text-sm max-md:block">
              <thead className="bg-gray-50 text-[11px] uppercase tracking-wide text-gray-500 max-md:hidden">
                <tr className="border-b border-gray-200">
                  {team && th('Employee', 'employeeName')}
                  {th('Leave type')}
                  {th('Dates', 'fromDate')}
                  {th('Days', 'totalDays')}
                  {th('Status')}
                  {team && th('Actions', undefined, 'text-right')}
                </tr>
              </thead>
              <tbody className="max-md:block">
                {found.slice(0, ROWS).map((r) => (
                  <tr key={r.id} className="border-b border-gray-100 transition-colors last:border-0 hover:bg-blue-50 hover:shadow-[inset_4px_0_rgb(var(--brand-600,79_70_229))] max-md:flex max-md:flex-wrap max-md:items-center max-md:gap-x-3 max-md:py-2">
                    {team && (
                    <td className="px-3 py-2.5 max-md:w-full max-md:py-1">
                      <div className="flex items-center gap-2.5">
                        <Avatar name={r.employeeName} />
                        <div className="min-w-0">
                          <p className="font-medium text-gray-900">{r.employeeName}</p>
                          <p className="text-xs text-gray-500">{r.department ?? r.employeeCode}</p>
                        </div>
                      </div>
                    </td>
                    )}
                    <td className="px-3 py-2.5 text-gray-700 max-md:py-1">{r.leaveType.name}</td>
                    <td className="whitespace-nowrap px-3 py-2.5 text-gray-700 max-md:py-1">
                      {shortDate(r.fromDate)}
                      {r.toDate !== r.fromDate && ` – ${shortDate(r.toDate)}`}
                    </td>
                    <td className="whitespace-nowrap px-3 py-2.5 tabular-nums text-gray-700 max-md:py-1">
                      {fmtDays(r.totalDays)}
                      <span className="md:hidden"> days</span>
                    </td>
                    <td className="px-3 py-2.5 max-md:py-1">
                      <span className={`whitespace-nowrap rounded-full px-2 py-0.5 text-xs font-medium ring-1 ring-inset ${BADGE[r.status]}`}>{LEAVE_STATUS_LABEL[r.status]}</span>
                    </td>
                    {team && (
                      <td className="whitespace-nowrap px-3 py-2.5 text-right max-md:ml-auto max-md:py-1">
                        {mayApprove(r) && (
                          <button type="button" onClick={() => { setNote(''); setAsk({ row: r, approve: true }); }} aria-label={`Approve leave of ${r.employeeName}`} title="Approve" className="mr-1 inline-flex rounded-lg border border-gray-200 p-1.5 text-green-700 transition hover:border-green-300 hover:bg-green-50">
                            <Icon name="check" className="h-4 w-4" />
                          </button>
                        )}
                        {mayDecide(r) && (
                          <button type="button" onClick={() => { setNote(''); setAsk({ row: r, approve: false }); }} aria-label={`Reject leave of ${r.employeeName}`} title="Reject" className="inline-flex rounded-lg border border-gray-200 p-1.5 text-red-600 transition hover:border-red-300 hover:bg-red-50">
                            <Icon name="x" className="h-4 w-4" />
                          </button>
                        )}
                      </td>
                    )}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
          {found.length > ROWS && <p className="mt-2 text-xs text-gray-500">Showing {ROWS} of {found.length}.</p>}
        </>
      )}

      {ask && (
        <Modal
          title={ask.approve ? 'Approve leave?' : 'Reject leave?'}
          subtitle={`${ask.row.employeeName} · ${ask.row.leaveType.name} · ${shortDate(ask.row.fromDate)} to ${shortDate(ask.row.toDate)} (${fmtDays(ask.row.totalDays)} days)`}
          size="sm"
          busy={busy}
          onClose={() => setAsk(null)}
          footer={
            <>
              <button type="button" onClick={() => setAsk(null)} disabled={busy} className="rounded-lg border border-gray-300 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50">Cancel</button>
              <button type="button" onClick={confirm} disabled={busy} className={`rounded-lg px-4 py-2 text-sm font-medium text-white disabled:opacity-60 ${ask.approve ? 'bg-green-600 hover:bg-green-700' : 'bg-red-600 hover:bg-red-700'}`}>
                {busy ? 'Saving…' : ask.approve ? 'Approve' : 'Reject'}
              </button>
            </>
          }
        >
          <label className="block text-sm font-medium text-gray-700">
            Note (optional)
            <textarea value={note} onChange={(e) => setNote(e.target.value)} maxLength={300} rows={3} className="mt-1 w-full rounded-lg border border-gray-300 px-3 py-2 text-sm font-normal focus:border-blue-500 focus:outline-none focus:ring-1 focus:ring-blue-500" />
          </label>
          {ask.approve && !isHr && <p className="mt-2 text-xs text-gray-500">After your approval, HR confirms the leave.</p>}
        </Modal>
      )}
    </Card>
  );
}
