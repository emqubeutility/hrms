import React, { useEffect, useMemo, useState } from 'react';
import { CompOffRow, getCompOff } from '../../lib/leave-api';
import Select from '../Select';
import Pagination from '../Pagination';
import { usePagedRows } from '../../lib/usePagedRows';

const STATE: Record<CompOffRow['state'], { text: string; tone: string }> = {
  ACTIVE: { text: 'Active', tone: '' },
  EXPIRING: { text: 'Expiring soon', tone: 'warn' },
  USED: { text: 'Used', tone: 'off' },
  EXPIRED: { text: 'Expired', tone: 'bad' },
};
type SortKey = 'employee' | 'worked' | 'earned' | 'used' | 'left' | 'expires' | 'status';
const SORT_VALUE: Record<SortKey, (r: CompOffRow) => string | number> = {
  employee: (r) => r.employeeName,
  worked: (r) => r.workedOn ?? r.creditedOn,
  earned: (r) => r.quantity,
  used: (r) => r.used,
  left: (r) => r.remaining,
  // Never expires sorts after every date.
  expires: (r) => r.expiresOn ?? '9999',
  status: (r) => STATE[r.state].text,
};
const nice = (d: string) => new Date(`${d}T00:00:00Z`).toLocaleDateString('en-GB', { weekday: 'short', day: '2-digit', month: 'short', year: 'numeric', timeZone: 'UTC' });

const days = (n: number) => `${n} day${n === 1 ? '' : 's'}`;

function expiryText(r: CompOffRow) {
  if (!r.expiresOn) return 'Never expires';
  if (r.state === 'EXPIRED') return `Expired ${nice(r.expiresOn)}`;
  if (r.state === 'USED') return `Would expire ${nice(r.expiresOn)}`;
  const left = r.daysLeft === 0 ? 'today' : r.daysLeft === 1 ? 'tomorrow' : `in ${r.daysLeft} days`;
  return `${nice(r.expiresOn)} (${left})`;
}

/**
 * Comp off credits with what became of each: still usable and when it runs out, used, or lost to expiry.
 * `scope` "me" is the person's own list; "team" is the people the viewer manages.
 */
export default function CompOffList({ scope, hideWhenEmpty = false }: { scope: 'me' | 'team'; hideWhenEmpty?: boolean }) {
  const [rows, setRows] = useState<CompOffRow[] | null>(null);
  const [error, setError] = useState('');
  const [empFilter, setEmpFilter] = useState<string[]>([]);
  const [stateFilter, setStateFilter] = useState<string[]>([]);
  const team = scope === 'team';

  useEffect(() => {
    getCompOff(scope).then((r) => setRows(r.data)).catch((e: any) => { setError(e.message || 'Could not load comp off'); setRows([]); });
  }, [scope]);

  const empOptions = useMemo(() => {
    const seen = new Map<number, { value: string; label: string }>();
    for (const r of rows ?? []) if (!seen.has(r.employeeId)) seen.set(r.employeeId, { value: String(r.employeeId), label: `${r.employeeName} (${r.employeeCode})` });
    return [...seen.values()].sort((a, b) => a.label.localeCompare(b.label));
  }, [rows]);

  const shown = useMemo(
    () => (rows ?? []).filter((r) => (empFilter.length === 0 || empFilter.includes(String(r.employeeId))) && (stateFilter.length === 0 || stateFilter.includes(r.state))),
    [rows, empFilter, stateFilter],
  );
  const [sort, setSort] = useState<{ by: SortKey; dir: number }>({ by: 'worked', dir: -1 });
  const ordered = useMemo(() => {
    const value = SORT_VALUE[sort.by];
    return [...shown].sort((x, y) => {
      const i = value(x), j = value(y);
      return (typeof i === 'number' ? i - (j as number) : i.localeCompare(String(j))) * sort.dir;
    });
  }, [shown, sort]);
  const paged = usePagedRows(ordered);
  const sortHead = (by: SortKey, text: string) => (
    <th aria-sort={sort.by === by ? (sort.dir > 0 ? 'ascending' : 'descending') : 'none'}>
      <button type="button" className={sort.by === by ? (sort.dir > 0 ? 'asc' : 'desc') : ''} onClick={() => setSort({ by, dir: sort.by === by ? -sort.dir : 1 })}>{text}</button>
    </th>
  );
  const sorted = (by: SortKey) => (sort.by === by ? 'sorted' : '');
  const usable = shown.filter((r) => r.state === 'ACTIVE' || r.state === 'EXPIRING');
  const expiringDays = shown.filter((r) => r.state === 'EXPIRING').reduce((s, r) => s + r.remaining, 0);
  const lostDays = shown.filter((r) => r.state === 'EXPIRED').reduce((s, r) => s + r.lost, 0);
  const filtersOn = empFilter.length > 0 || stateFilter.length > 0;

  if (rows === null) return <p className="text-sm text-gray-400">Loading…</p>;
  if (hideWhenEmpty && rows.length === 0) return null;

  return (
    <section className="el team co">
      <div className="el-head">
        <div>
          <h2>{team ? 'Comp off' : 'My comp off'}</h2>
          <p>Each day worked on a holiday or weekly off that earned comp off, and when it runs out. Comp off that is not used by its expiry date is lost.</p>
        </div>
      </div>
      {error && <p role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{error}</p>}

      <div className="stats">
        <div><span>Available now</span><b>{days(usable.reduce((n, r) => n + r.remaining, 0))}</b></div>
        <div className={expiringDays > 0 ? 'warn' : ''}><span>Expiring within 7 days</span><b>{days(expiringDays)}</b></div>
        <div><span>Lost to expiry</span><b>{days(lostDays)}</b></div>
      </div>

      <div className="panel">
        <div className="tools">
          {team && <Select multiple aria-label="Employees" options={empOptions} values={empFilter} onValuesChange={setEmpFilter} placeholder="All employees" allText="All employees" noun="employees" className="filter" />}
          <Select
            multiple
            aria-label="Status"
            options={Object.entries(STATE).map(([value, x]) => ({ value, label: x.text }))}
            values={stateFilter}
            onValuesChange={setStateFilter}
            placeholder="Any status"
            allText="Any status"
            noun="statuses"
            className="filter"
          />
          {filtersOn && <button type="button" className="clear" onClick={() => { setEmpFilter([]); setStateFilter([]); }}>Clear filters</button>}
        </div>
        <div className="scroll">
          <table className="noact">
            <thead>
              <tr>
                {team && sortHead('employee', 'Employee')}
                {sortHead('worked', 'Worked on')}
                {sortHead('earned', 'Earned')}
                {sortHead('used', 'Used')}
                {sortHead('left', 'Left')}
                {sortHead('expires', 'Expires')}
                {sortHead('status', 'Status')}
              </tr>
            </thead>
            <tbody>
              {paged.pageRows.map((r) => (
                <tr key={r.id}>
                  {team && (
                    <td className={sorted('employee')}>
                      <div className="who">
                        <span className="av" aria-hidden="true">{r.employeeName.split(/\s+/).map((w) => w[0]).slice(0, 2).join('').toUpperCase()}</span>
                        <div>
                          <b>{r.employeeName}</b>
                          <small className="code">{r.employeeCode}</small>
                        </div>
                      </div>
                    </td>
                  )}
                  <td data-label="Worked on" className={`nowrap ${sorted('worked')}`}>{nice(r.workedOn ?? r.creditedOn)}</td>
                  <td data-label="Earned" className={sorted('earned')}>{r.quantity}</td>
                  <td data-label="Used" className={sorted('used')}>{r.used}</td>
                  <td data-label="Left" className={sorted('left')}>{r.state === 'EXPIRED' ? <span className="pill bad">{r.lost} lost</span> : <b>{r.remaining}</b>}</td>
                  <td data-label="Expires" className={sorted('expires')}>{expiryText(r)}</td>
                  <td data-label="Status" className={`nowrap ${sorted('status')}`}><span className={`pill ${STATE[r.state].tone}`}>{STATE[r.state].text}</span></td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        {shown.length === 0 && <div className="empty">{filtersOn ? 'Nothing matches these filters.' : 'No comp off yet.'}</div>}
        {shown.length > 0 && <Pagination {...paged.pagination} />}
      </div>
    </section>
  );
}
