import React, { useEffect, useMemo, useState } from 'react';
import { useRouter } from 'next/router';
import { useAuth } from '../../lib/auth';
import { ExceptionKind, ExceptionRow, SummaryRow, downloadCsv, getAttendanceExceptions, getAttendanceSummary, minutesText } from '../../lib/attendance-marking-api';
import Pagination from '../../components/Pagination';
import DateInput from '../../components/DateInput';
import { usePagedRows } from '../../lib/usePagedRows';

type Kind = 'summary' | ExceptionKind;
const REPORTS: { key: Kind; label: string; hint: string }[] = [
  { key: 'summary', label: 'Summary', hint: 'One line per employee for the period' },
  { key: 'late', label: 'Late', hint: 'Days with late minutes' },
  { key: 'short', label: 'Short hours', hint: 'Days worked less than required' },
  { key: 'overtime', label: 'Overtime', hint: 'Days with overtime' },
  { key: 'missing-punch', label: 'Missing punch', hint: 'An IN with no OUT' },
  { key: 'absent', label: 'Absent', hint: 'Absent and not found present' },
  { key: 'pending', label: 'Pending approval', hint: 'Days nobody has approved' },
];

const iso = (y: number, m: number, d: number) => new Date(Date.UTC(y, m, d)).toISOString().slice(0, 10);
type Period = 'week' | 'month' | 'previous' | 'custom';
const PERIODS: [Period, string][] = [['week', 'This week'], ['month', 'This month'], ['previous', 'Last month'], ['custom', 'Custom dates']];
/** The week starts on Monday. */
const range = (p: Exclude<Period, 'custom'>): [string, string] => {
  const d = new Date(), y = d.getFullYear(), m = d.getMonth(), day = d.getDate(), monday = day - ((d.getDay() + 6) % 7);
  if (p === 'week') return [iso(y, m, monday), iso(y, m, monday + 6)];
  return p === 'month' ? [iso(y, m, 1), iso(y, m + 1, 0)] : [iso(y, m - 1, 1), iso(y, m, 0)];
};
type Summary = { statuses: { code: string; name: string; color: string }[]; rows: SummaryRow[]; truncated: boolean };
type Column<T> = { head: string; value: (r: T) => string | number; cell: (r: T) => React.ReactNode };
const who = (r: { employeeName: string; employeeCode: string }) => (<><b>{r.employeeName}</b><small>{r.employeeCode}</small></>);
const time = (m: number) => (m ? minutesText(m) : <span className="none">—</span>);
const hm = (iso: string | null) => (iso ? new Date(iso).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' }) : '—');

/** Attendance reports for managers (their team) and HR (their branches), with CSV download. */
export default function AttendanceReportsPage() {
  const { isAuthenticated } = useAuth();
  const [kind, setKind] = useState<Kind>('summary');
  const [period, setPeriod] = useState<Period>('month');
  const [[from, to], setDates] = useState<[string, string]>(() => range('month'));
  const [summary, setSummary] = useState<Summary | null>(null);
  // One list per report, so every card can show its count.
  const [lists, setLists] = useState<Partial<Record<ExceptionKind, ExceptionRow[]>>>({});
  const [error, setError] = useState('');
  const [search, setSearch] = useState('');
  const [sort, setSort] = useState({ col: 0, dir: 1 });
  const [printing, setPrinting] = useState(false);

  // The home page links here with the report and period already chosen.
  const router = useRouter();
  useEffect(() => {
    const { kind: k, from: f, to: t } = router.query;
    if (typeof k === 'string' && REPORTS.some((r) => r.key === k)) setKind(k as Kind);
    if (typeof f === 'string' && typeof t === 'string' && /^\d{4}-\d{2}-\d{2}$/.test(f) && /^\d{4}-\d{2}-\d{2}$/.test(t)) {
      setPeriod('custom');
      setDates([f, t]);
    }
  }, [router.query]);

  useEffect(() => {
    if (!isAuthenticated) return;
    let stale = false;
    setSummary(null);
    setLists({});
    setError('');
    const fail = (e: any) => { if (!stale) setError(e.message || 'Could not load the report'); };
    getAttendanceSummary(from, to).then((r) => { if (!stale) setSummary(r.data); }).catch(fail);
    for (const { key } of REPORTS) {
      if (key === 'summary') continue;
      getAttendanceExceptions(key, from, to).then((r) => { if (!stale) setLists((p) => ({ ...p, [key]: r.data })); }).catch(fail);
    }
    return () => { stale = true; };
  }, [isAuthenticated, from, to]);

  const statuses = summary?.statuses ?? [];
  const summaryColumns: Column<SummaryRow>[] = [
    { head: 'Employee', value: (r) => r.employeeName, cell: who },
    {
      head: 'Attendance',
      value: (r) => r.days.PRESENT ?? 0,
      cell: (r) => {
        const parts = statuses.filter((s) => r.days[s.code]);
        const text = parts.map((s) => `${s.name} ${r.days[s.code]}`).join(', ');
        return (
          <span className="bar" role="img" aria-label={text} title={text}>
            {parts.map((s) => <i key={s.code} style={{ flexGrow: r.days[s.code], background: s.color }} />)}
          </span>
        );
      },
    },
    { head: 'Present', value: (r) => r.days.PRESENT ?? 0, cell: (r) => r.days.PRESENT ?? 0 },
    { head: 'Late', value: (r) => r.lateMinutes, cell: (r) => (r.lateDays ? <span className="pill warn">{r.lateDays}d / {r.lateMinutes}m</span> : <span className="none">—</span>) },
    { head: 'Absent', value: (r) => r.days.ABSENT ?? 0, cell: (r) => (r.days.ABSENT ? <span className="pill bad">{r.days.ABSENT}</span> : <span className="none">—</span>) },
    { head: 'Worked', value: (r) => r.workedMinutes, cell: (r) => time(r.workedMinutes) },
    { head: 'Short', value: (r) => r.shortMinutes, cell: (r) => time(r.shortMinutes) },
    { head: 'Overtime', value: (r) => r.overtimeMinutes, cell: (r) => time(r.overtimeMinutes) },
    { head: 'Pending', value: (r) => r.pending, cell: (r) => r.pending || <span className="none">—</span> },
  ];
  const dayColumns: Column<ExceptionRow>[] = [
    { head: 'Employee', value: (r) => r.employeeName, cell: who },
    { head: 'Date', value: (r) => r.date, cell: (r) => new Date(`${r.date}T00:00:00Z`).toLocaleDateString('en-GB', { weekday: 'short', day: '2-digit', month: 'short', timeZone: 'UTC' }) },
    { head: 'Status', value: (r) => r.statusName, cell: (r) => <span className="status" style={{ '--c': r.statusColor } as React.CSSProperties}>{r.statusName}</span> },
    { head: 'In', value: (r) => r.firstInAt ?? '', cell: (r) => hm(r.firstInAt) },
    { head: 'Out', value: (r) => r.lastOutAt ?? '', cell: (r) => hm(r.lastOutAt) },
    { head: 'Late', value: (r) => r.lateMinutes, cell: (r) => (r.lateMinutes ? <span className="pill warn">{r.lateMinutes} min</span> : <span className="none">—</span>) },
    { head: 'Worked / required', value: (r) => r.workedMinutes ?? 0, cell: (r) => `${minutesText(r.workedMinutes)} / ${minutesText(r.requiredMinutes)}` },
    { head: 'Short', value: (r) => r.shortMinutes, cell: (r) => time(r.shortMinutes) },
    { head: 'Overtime', value: (r) => r.overtimeMinutes, cell: (r) => time(r.overtimeMinutes) },
    { head: 'Approval', value: (r) => (r.approved ? 1 : 0), cell: (r) => <span className={`pill ${r.approved ? '' : 'warn'}`}>{r.approved ? 'Approved' : 'Pending'}</span> },
  ];

  const data: any[] | undefined = kind === 'summary' ? summary?.rows : lists[kind];
  const columns = (kind === 'summary' ? summaryColumns : dayColumns) as Column<any>[];
  const term = search.trim().toLowerCase();
  const shown = useMemo(() => (data ?? []).filter((r) => !term || `${r.employeeName} ${r.employeeCode}`.toLowerCase().includes(term)), [data, term]);
  const value = columns[sort.col].value;
  const ordered = [...shown].sort((a, b) => {
    const x = value(a), y = value(b);
    return (typeof x === 'number' ? x - (y as number) : String(x).localeCompare(String(y))) * sort.dir;
  });
  const paged = usePagedRows(ordered);

  // Printing shows every row, not only the current page.
  useEffect(() => {
    if (!printing) return;
    window.print();
    setPrinting(false);
  }, [printing]);

  const csv = () => {
    if (kind === 'summary') {
      downloadCsv(`attendance-summary-${from}-${to}.csv`, ['Code', 'Employee', ...statuses.map((s) => s.name), 'Late days', 'Late minutes', 'Worked minutes', 'Short minutes', 'Overtime minutes', 'Pending days'],
        (ordered as SummaryRow[]).map((r) => [r.employeeCode, r.employeeName, ...statuses.map((s) => r.days[s.code] ?? 0), r.lateDays, r.lateMinutes, r.workedMinutes, r.shortMinutes, r.overtimeMinutes, r.pending]));
    } else {
      downloadCsv(`attendance-${kind}-${from}-${to}.csv`, ['Date', 'Code', 'Employee', 'Status', 'In', 'Out', 'Late min', 'Worked min', 'Required min', 'Short min', 'Overtime min', 'Approved'],
        (ordered as ExceptionRow[]).map((r) => [r.date, r.employeeCode, r.employeeName, r.statusName, hm(r.firstInAt), hm(r.lastOutAt), r.lateMinutes, r.workedMinutes, r.requiredMinutes, r.shortMinutes, r.overtimeMinutes, r.approved ? 'Yes' : 'No']));
    }
  };

  const cur = REPORTS.find((r) => r.key === kind)!;
  const choose = (k: Kind) => { setKind(k); setSort({ col: 0, dir: 1 }); paged.pagination.onPageChange(1); };
  const choosePeriod = (p: Period) => { setPeriod(p); if (p !== 'custom') setDates(range(p)); };

  return (
    <div className="el rep">
      <div className="el-head">
        <div>
          <h2>Attendance reports</h2>
          <p>{cur.hint}. Choose a period, then click a card to see that report.</p>
        </div>
        <div className="head-acts">
          <button type="button" className="cols" disabled={!ordered.length} onClick={() => setPrinting(true)}>Print</button>
          <button type="button" className="add" disabled={!ordered.length} onClick={csv}>Download CSV ({ordered.length})</button>
        </div>
      </div>
      <p className="print-only">{cur.label}: {from} to {to}</p>

      <div className="periods">
        {PERIODS.map(([p, text]) => <button key={p} type="button" className="cols" aria-pressed={period === p} onClick={() => choosePeriod(p)}>{text}</button>)}
        {period === 'custom' && (
          <>
            <DateInput aria-label="From" placeholder="From" value={from} onChange={(v) => v && setDates([v, to])} className="filter" />
            <DateInput aria-label="To" placeholder="To" min={from} value={to} onChange={(v) => v && setDates([from, v])} className="filter" />
          </>
        )}
      </div>

      <div className="tiles">
        {REPORTS.map((r) => {
          const count = r.key === 'summary' ? summary?.rows.length : lists[r.key]?.length;
          return (
            <button key={r.key} type="button" aria-pressed={kind === r.key} onClick={() => choose(r.key)}>
              <span>{r.label}</span>
              <b>{count ?? '…'}</b>
              <small>{r.key === 'summary' ? 'employees' : 'days'}</small>
            </button>
          );
        })}
      </div>

      {error && <p role="alert" className="rounded-lg border border-red-200 bg-red-50 px-3.5 py-2.5 text-sm text-red-700">{error}</p>}
      {summary?.truncated && kind === 'summary' && <p className="rounded-lg border border-amber-200 bg-amber-50 px-3.5 py-2.5 text-sm text-amber-800">The period has too many days to show in full. Use a shorter period.</p>}

      <section className="panel">
        <div className="tools">
          <input type="search" aria-label="Search employee" placeholder="Search employee" value={search} onChange={(e) => { setSearch(e.target.value); paged.pagination.onPageChange(1); }} />
          {kind === 'summary' && (
            <div className="legend">
              {statuses.filter((s) => summary?.rows.some((r) => r.days[s.code])).map((s) => <span key={s.code} className="status" style={{ '--c': s.color } as React.CSSProperties}>{s.name}</span>)}
            </div>
          )}
        </div>
        <div className="scroll">
          <table className="noact" aria-busy={!data}>
            <thead>
              <tr>
                {columns.map((c, i) => (
                  <th key={c.head} aria-sort={sort.col === i ? (sort.dir > 0 ? 'ascending' : 'descending') : 'none'}>
                    <button type="button" className={sort.col === i ? (sort.dir > 0 ? 'asc' : 'desc') : ''} onClick={() => setSort({ col: i, dir: sort.col === i ? -sort.dir : 1 })}>{c.head}</button>
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {(printing ? ordered : paged.pageRows).map((r, n) => (
                <tr key={`${r.employeeId}-${r.date ?? ''}-${n}`}>
                  {columns.map((c, i) => <td key={c.head} className={`nowrap ${sort.col === i ? 'sorted' : ''}`}>{c.cell(r)}</td>)}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
        {!ordered.length && <div className="empty">{!data && !error ? 'Loading...' : term ? 'No employee matches.' : 'Nothing to report for this period.'}</div>}
        {ordered.length > 0 && <Pagination {...paged.pagination} />}
      </section>
    </div>
  );
}
