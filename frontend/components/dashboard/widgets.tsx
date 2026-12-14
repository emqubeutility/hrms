import React from 'react';
import Link from 'next/link';
import { Insights, NotificationItem, TeamToday } from '../../lib/dashboard-api';
import { fmtDays } from '../../lib/leave-api';
import { Avatar, Card, Empty, Icon, IconName, Pill, ago, shortDate } from './ui';

/** A soft area line along the bottom of a figure card, drawn from real values only. */
function Spark({ values }: { values: number[] }) {
  if (!values.length) return <div className="ph-spark" />;
  const series = values.length === 1 ? [values[0], values[0]] : values;
  const max = Math.max(...series);
  const flat = max === Math.min(...series);
  // Unchanging data is a level band: near the bottom for zero, part way up otherwise.
  const y = (v: number) => (flat ? (v ? 30 : 42) : 42 - (v / (max || 1)) * 30);
  const step = 200 / (series.length - 1);
  // Level control points make a smooth curve that never goes above or below the real values.
  const curve = series.slice(1).map((v, i) => `C${(i + 0.5) * step} ${y(series[i])} ${(i + 0.5) * step} ${y(v)} ${(i + 1) * step} ${y(v)}`);
  return (
    <svg className="ph-spark" viewBox="0 0 200 50" preserveAspectRatio="none" aria-hidden="true">
      <path d={`M0 ${y(series[0])} ${curve.join(' ')} V50 H0 Z`} />
    </svg>
  );
}

export function Kpi({ label, value, detail, icon, href, spark = [] }: { label: string; value: React.ReactNode; detail: string; icon: IconName; href?: string; spark?: number[] }) {
  const body = (
    <>
      <span className="ph-sic"><Icon name={icon} /></span>
      <p>{label}</p>
      <b>{value}</b>
      <small title={detail}>{detail}</small>
      <Spark values={spark} />
    </>
  );
  return href ? <Link href={href} className="ph-stat">{body}</Link> : <div className="ph-stat">{body}</div>;
}

const SHADES = ['var(--p)', 'var(--s1)', 'var(--s2)', 'var(--s3)'];

export function Departments({ departments }: { departments: { name: string; count: number }[] }) {
  const total = departments.reduce((s, d) => s + d.count, 0);
  const rest = departments.slice(3).reduce((s, d) => s + d.count, 0);
  const rows = departments.length > 4 ? [...departments.slice(0, 3), { name: 'Other', count: rest }] : departments;
  let done = 0;
  return (
    <Card title="Departments">
      {total === 0 ? (
        <Empty>No employees yet.</Empty>
      ) : (
        <>
          <div className="ph-donut">
            <svg viewBox="0 0 40 40" aria-hidden="true">
              {rows.map((d, i) => {
                const share = (d.count / total) * 100;
                const offset = -done;
                done += share;
                return <circle key={d.name} cx="20" cy="20" r="15.915" style={{ stroke: SHADES[i] }} strokeDasharray={`${share} ${100 - share}`} strokeDashoffset={offset} />;
              })}
            </svg>
            <div>
              <b>{total}</b>
              <span style={{ color: 'var(--muted)' }}>{total === 1 ? 'person' : 'people'}</span>
            </div>
          </div>
          {rows.map((d, i) => (
            <div key={d.name} className="ph-dept" title={`${d.name}: ${d.count}`}>
              <span>{d.name}</span>
              <div className="ph-meter"><i style={{ width: `${(d.count / total) * 100}%`, ['--c' as string]: SHADES[i] }} /></div>
              <b>{Math.round((d.count / total) * 100)}%</b>
            </div>
          ))}
        </>
      )}
    </Card>
  );
}

/** A labelled number that links to the list behind it. */
function Line({ label, count, href, icon }: { label: string; count: number; href: string; icon: IconName }) {
  return (
    <Link href={href} className="ph-line">
      <span className="ph-lic"><Icon name={icon} /></span>
      <span>{label}</span>
      <b>{count}</b>
    </Link>
  );
}

export function Exceptions({ data, team }: { data: NonNullable<Insights['exceptions']>; team: TeamToday }) {
  const report = (kind: string) => `/attendance/reports?kind=${kind}&from=${data.from}&to=${data.to}`;
  return (
    <Card title="Attendance exceptions" action={<Pill>Last 7 days</Pill>}>
      <Line label="Late arrivals" count={data.late} href={report('late')} icon="clock" />
      <Line label="Not checked in today" count={Math.max(0, team.notYetIn - team.offToday)} href="/attendance/team" icon="users" />
      <Line label="Missing check-out" count={data.missingOut} href={report('missing-punch')} icon="doc" />
      <Line label="Absent" count={data.absent} href={report('absent')} icon="calendar" />
    </Card>
  );
}

export function OutToday({ data }: { data: NonNullable<Insights['outToday']> }) {
  return (
    <Card title="Who is out today" action={<Pill>{data.total} {data.total === 1 ? 'person' : 'people'}</Pill>}>
      {data.people.length === 0 ? (
        <Empty>Nobody is on leave today.</Empty>
      ) : (
        data.people.map((p) => (
          <div key={p.id} className="ph-who">
            <Avatar name={p.name} />
            <div>
              <b>{p.name}</b>
              <span>{[p.department, p.type].filter(Boolean).join(' · ')}</span>
            </div>
            <em>until {shortDate(p.until)}</em>
          </div>
        ))
      )}
    </Card>
  );
}

export function Celebrations({ items }: { items: NonNullable<Insights['celebrations']> }) {
  return (
    <Card title="Birthdays and anniversaries" action={<Pill>Next 30 days</Pill>}>
      {items.length === 0 ? (
        <Empty>None in the next 30 days.</Empty>
      ) : (
        items.slice(0, 4).map((c) => (
          <div key={`${c.kind}-${c.employeeId}`} className="ph-who">
            <Avatar name={c.name} />
            <div>
              <b>{c.name}</b>
              <span>{c.kind === 'BIRTHDAY' ? 'Birthday' : `${c.years} ${c.years === 1 ? 'year' : 'years'} with us`}</span>
            </div>
            <em>{c.inDays === 0 ? 'Today' : shortDate(c.date)}</em>
          </div>
        ))
      )}
    </Card>
  );
}

/** A module v10 shows that the system does not have yet: kept in its place, with no made-up figures. */
export function NotBuilt({ title, children }: { title: string; children: React.ReactNode }) {
  return (
    <Card title={title} action={<Pill>Coming soon</Pill>}>
      <Empty>{children}</Empty>
    </Card>
  );
}

function Bar({ label, value, share }: { label: string; value: string; share: number }) {
  return (
    <div className="ph-bal">
      <p><span>{label}</span><b>{value}</b></p>
      <div className="ph-meter"><i style={{ width: `${Math.min(100, Math.max(0, share))}%` }} /></div>
    </div>
  );
}

export function Onboarding({ data }: { data: NonNullable<Insights['onboarding']> }) {
  const n = data.newJoiners;
  const withDocs = n - data.withoutDocuments;
  return (
    <Card title="Onboarding" action={<Pill>{n} new</Pill>}>
      <Bar label="Documents collected" value={`${withDocs} of ${n}`} share={n ? (withDocs / n) * 100 : 0} />
      <Bar label="Confirmations due in 30 days" value={String(data.confirmationsDue)} share={data.confirmationsDue ? 100 : 0} />
      <p className="mt-2 px-1.5 text-xs" style={{ color: 'var(--muted)' }}>New joiners are those from the last 30 days.</p>
    </Card>
  );
}

/** HR sees what changed across the organisation; everyone else sees their own notices. */
export function Activity({ changes, notes }: { changes: Insights['activity']; notes: NotificationItem[] }) {
  const rows = changes
    ? changes.map((a) => ({ id: a.id, title: `${a.label}: ${a.employeeName}`, detail: [a.actorName ? `by ${a.actorName}` : '', ago(a.at)].filter(Boolean).join(' · ') }))
    : notes.map((n) => ({ id: n.id, title: n.title, detail: n.detail }));
  return (
    <Card title={changes ? 'Recent activity' : 'For your attention'}>
      {rows.length === 0 ? (
        <Empty>Nothing new.</Empty>
      ) : (
        <ul className="ph-feed">
          {rows.slice(0, 4).map((r) => (
            <li key={r.id}>
              <b>{r.title}</b>
              <span>{r.detail}</span>
            </li>
          ))}
        </ul>
      )}
    </Card>
  );
}

export function LeaveBalance({ title, rows }: { title: string; rows: { name: string; left: number; granted: number | null }[] }) {
  const most = Math.max(...rows.map((r) => r.left), 0);
  return (
    <Card title={title}>
      {rows.length === 0 ? (
        <Empty>No leave balance yet.</Empty>
      ) : (
        rows.map((r) => (
          <Bar
            key={r.name}
            label={r.name}
            value={r.granted === null ? `${fmtDays(r.left)} days` : `${fmtDays(r.left)} of ${fmtDays(r.granted)} days`}
            share={(r.left / ((r.granted ?? most) || 1)) * 100}
          />
        ))
      )}
    </Card>
  );
}

export function ExpiringDocuments({ rows, expired }: { rows: NonNullable<Insights['expiringDocuments']>; expired: number }) {
  return (
    <Card title="Documents expiring" action={<Pill>30 days</Pill>}>
      {rows.length === 0 && expired === 0 ? (
        <Empty>No documents expired or expiring within 30 days.</Empty>
      ) : (
        <>
          {rows.map((r) => <Line key={r.name} label={r.name} count={r.count} href="/documents" icon="doc" />)}
          {expired > 0 && <Line label="Already expired" count={expired} href="/documents" icon="alert" />}
        </>
      )}
    </Card>
  );
}

export interface QuickAction {
  label: string;
  icon: IconName;
  /** No href: the module is not built yet. */
  href?: string;
}

export function QuickActions({ actions, upcoming }: { actions: QuickAction[]; upcoming?: { date: string; title: string; detail: string }[] }) {
  return (
    <Card title="Quick actions">
      <nav aria-label="Quick actions" className="ph-quick">
        {actions.map((a) =>
          a.href ? (
            <Link key={a.label} href={a.href}><Icon name={a.icon} />{a.label}</Link>
          ) : (
            <span key={a.label} title="Coming soon" aria-disabled="true"><Icon name={a.icon} />{a.label}</span>
          ),
        )}
      </nav>
      {upcoming && <h2 className="mb-2 mt-5 text-base font-bold">Upcoming holidays</h2>}
      {!upcoming ? null : upcoming.length === 0 ? (
        <Empty>No holidays coming up soon.</Empty>
      ) : (
        upcoming.map((u) => {
          const [d, month] = shortDate(u.date).split(' ');
          return (
            <div key={`${u.date}-${u.title}`} className="ph-who">
              <span className="ph-date">{d}<small>{month}</small></span>
              <div>
                <b>{u.title}</b>
                <span>{u.detail}</span>
              </div>
            </div>
          );
        })
      )}
    </Card>
  );
}

const time = (iso: string | null) => (iso ? new Date(iso).toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' }) : '—');

export function TodayAttendance({ rows }: { rows: NonNullable<Insights['attendanceToday']> }) {
  const shown = rows.slice(0, 10);
  return (
    <Card title="Today's attendance" action={<Link href="/attendance/team" className="ph-pill">View all {rows.length}</Link>}>
      {rows.length === 0 ? (
        <Empty>No employees to show.</Empty>
      ) : (
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm">
            <thead className="bg-gray-50 text-[11px] uppercase tracking-wide text-gray-500">
              <tr>{['Employee', 'Check in', 'Check out', 'Status'].map((h) => <th key={h} className="px-3 py-2 font-medium">{h}</th>)}</tr>
            </thead>
            <tbody>
              {shown.map((r) => (
                <tr key={r.employeeId} className="border-b border-gray-100 last:border-0 hover:bg-blue-50">
                  <td className="px-3 py-2">
                    <div className="flex items-center gap-2.5"><Avatar name={r.name} /><span className="font-medium">{r.name}</span></div>
                  </td>
                  <td className="whitespace-nowrap px-3 py-2 tabular-nums">{time(r.firstInAt)}</td>
                  <td className="whitespace-nowrap px-3 py-2 tabular-nums">{time(r.lastOutAt)}</td>
                  <td className="whitespace-nowrap px-3 py-2">
                    <span className="ph-pill" style={{ ['--c' as string]: !r.status ? '#6b7280' : r.lateMinutes ? '#c27c0e' : r.firstInAt ? '#0f9d76' : 'var(--p)' }}>
                      {r.status ?? 'Not marked'}{r.lateMinutes ? ` · ${r.lateMinutes} min late` : ''}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </Card>
  );
}
