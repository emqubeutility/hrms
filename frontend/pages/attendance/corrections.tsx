import React, { useCallback, useEffect, useState } from 'react';
import Pagination from '../../components/Pagination';
import { usePagedRows } from '../../lib/usePagedRows';
import { useAuth } from '../../lib/auth';
import { Regularization, decideCorrection, getTeamCorrections } from '../../lib/attendance-marking-api';

type SortKey = 'employee' | 'date' | 'in' | 'out' | 'reason' | 'status';
const SORT_VALUE: Record<SortKey, (r: Regularization) => string> = {
  employee: (r) => r.employeeName ?? '',
  date: (r) => r.date,
  in: (r) => r.requestedIn ?? '',
  out: (r) => r.requestedOut ?? '',
  reason: (r) => r.reason,
  status: (r) => r.status,
};

/** Managers and HR: approve or reject correction requests from their team. */
export default function CorrectionRequestsPage() {
  const { isAuthenticated } = useAuth();
  const [rows, setRows] = useState<Regularization[]>([]);
  const [status, setStatus] = useState<'PENDING' | ''>('PENDING');
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(0);
  const [search, setSearch] = useState('');
  const [sort, setSort] = useState<{ by: SortKey; dir: number }>({ by: 'date', dir: -1 });
  const [note, setNote] = useState<Record<number, string>>({});

  const load = useCallback(async () => {
    setLoading(true);
    try {
      setRows((await getTeamCorrections(status || undefined)).data);
      setError('');
    } catch (e: any) {
      setError(e.message || 'Could not load the requests');
    } finally {
      setLoading(false);
    }
  }, [status]);
  useEffect(() => {
    if (isAuthenticated) load();
  }, [isAuthenticated, load]);

  const decide = async (r: Regularization, approve: boolean) => {
    setError('');
    setBusy(r.id);
    try {
      await decideCorrection(r.id, approve, note[r.id]);
      await load();
    } catch (e: any) {
      setError(e.message || 'Could not save the decision');
    } finally {
      setBusy(0);
    }
  };

  const term = search.trim().toLowerCase();
  const value = SORT_VALUE[sort.by];
  const ordered = rows
    .filter((r) => !term || `${r.employeeName} ${r.employeeCode}`.toLowerCase().includes(term))
    .sort((a, b) => value(a).localeCompare(value(b)) * sort.dir);
  const paged = usePagedRows(ordered);
  const sortHead = (by: SortKey, text: string) => (
    <th aria-sort={sort.by === by ? (sort.dir > 0 ? 'ascending' : 'descending') : 'none'}>
      <button type="button" className={sort.by === by ? (sort.dir > 0 ? 'asc' : 'desc') : ''} onClick={() => setSort({ by, dir: sort.by === by ? -sort.dir : 1 })}>{text}</button>
    </th>
  );
  const sorted = (by: SortKey) => (sort.by === by ? 'sorted' : '');

  return (
    <div className="el team">
      <div className="el-head">
        <div>
          <h2>Correction requests</h2>
          <p>Approving applies the corrected times to the day, and late, short hours and overtime are worked out again.</p>
        </div>
      </div>

      {error && <p role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{error}</p>}

      <section className="panel">
        <div role="tablist" className="tabs">
          <button type="button" role="tab" aria-selected={status === 'PENDING'} onClick={() => setStatus('PENDING')}>Waiting</button>
          <button type="button" role="tab" aria-selected={status === ''} onClick={() => setStatus('')}>All</button>
        </div>
        <div className="tools">
          <input type="search" aria-label="Search employee" placeholder="Search employee" value={search} onChange={(e) => { setSearch(e.target.value); paged.pagination.onPageChange(1); }} />
        </div>
        <div className="scroll">
          <table aria-busy={loading}>
            <thead>
              <tr>
                {sortHead('employee', 'Employee')}
                {sortHead('date', 'Date')}
                {sortHead('in', 'New IN')}
                {sortHead('out', 'New OUT')}
                {sortHead('reason', 'Reason')}
                {sortHead('status', 'Status')}
                <th>Decision</th>
              </tr>
            </thead>
            <tbody>
              {!loading && paged.pageRows.map((r) => (
                <tr key={r.id}>
                  <td className={sorted('employee')}>
                    <div className="who">
                      <span className="av" aria-hidden="true">{(r.employeeName ?? '').split(/\s+/).map((w) => w[0]).slice(0, 2).join('').toUpperCase()}</span>
                      <div>
                        <b>{r.employeeName}</b>
                        <small className="code">{r.employeeCode}</small>
                      </div>
                    </div>
                  </td>
                  <td data-label="Date" className={`nowrap ${sorted('date')}`}>{new Date(`${r.date}T00:00:00Z`).toLocaleDateString('en-GB', { weekday: 'short', day: '2-digit', month: 'short', timeZone: 'UTC' })}</td>
                  <td data-label="New IN" className={`nowrap ${sorted('in')}`}>{r.requestedIn ?? <span className="none">unchanged</span>}</td>
                  <td data-label="New OUT" className={`nowrap ${sorted('out')}`}>{r.requestedOut ?? <span className="none">unchanged</span>}</td>
                  <td data-label="Reason" className={`reason ${sorted('reason')}`}>{r.reason}</td>
                  <td data-label="Status" className={sorted('status')}>
                    <span className={`pill ${r.status === 'PENDING' ? 'warn' : r.status === 'REJECTED' ? 'bad' : ''}`}>{r.status.charAt(0) + r.status.slice(1).toLowerCase()}</span>
                  </td>
                  <td>
                    {r.status === 'PENDING' ? (
                      <div className="acts">
                        <input className="note" aria-label={`Note for ${r.employeeName}`} value={note[r.id] ?? ''} onChange={(e) => setNote({ ...note, [r.id]: e.target.value })} placeholder="Note (optional)" maxLength={300} />
                        <button type="button" className="view solid" disabled={!!busy} onClick={() => decide(r, true)}>{busy === r.id ? 'Saving…' : 'Approve'}</button>
                        <button type="button" className="view" disabled={!!busy} onClick={() => decide(r, false)}>Reject</button>
                      </div>
                    ) : (
                      <span className="none">—</span>
                    )}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        {(loading || ordered.length === 0) && (
          <div className="empty">{loading ? 'Loading...' : term ? 'No employee matches.' : status === 'PENDING' ? 'Nothing is waiting for you.' : 'No requests.'}</div>
        )}
        {ordered.length > 0 && <Pagination {...paged.pagination} />}
      </section>
    </div>
  );
}
