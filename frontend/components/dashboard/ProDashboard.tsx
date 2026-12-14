import React from 'react';
import Link from 'next/link';
import { ProSummary } from '../../lib/dashboard-api';
import { Avatar, Card, CardLink, Empty, Icon, Pill, shortDate } from './ui';
import { Kpi, QuickActions } from './widgets';

/* Home page of the PRO role: which documents to renew, and who has none on file. */

const daysUntil = (today: string, date: string) => Math.round((Date.parse(date) - Date.parse(today)) / 86_400_000);

function Due({ today, expiry }: { today: string; expiry: string }) {
  const days = daysUntil(today, expiry);
  const colour = days < 0 ? '#c2416c' : days <= 30 ? '#c27c0e' : 'var(--muted)';
  const text = days < 0 ? `Expired ${-days} day${days === -1 ? '' : 's'} ago` : days === 0 ? 'Expires today' : `Expires in ${days} day${days === 1 ? '' : 's'}`;
  return <em style={{ color: colour }}>{text}</em>;
}

const monthName = (month: string) => new Date(`${month}-01T00:00:00Z`).toLocaleDateString('en-GB', { month: 'long', year: 'numeric', timeZone: 'UTC' });

export default function ProDashboard({ data, today }: { data: ProSummary; today: string }) {
  const most = Math.max(...data.months.map((m) => m.count), 1);
  return (
    <>
      <div className="ph-stats">
        <Kpi label="Expired Documents" value={data.expired} detail={data.expired ? 'Renew these first' : 'Nothing has expired'} icon="alert" href="/documents?tab=expired" />
        <Kpi label="Expiring in 30 Days" value={data.within30} detail="Start the renewal now" icon="clock" href="/documents?tab=expiring" />
        <Kpi label="Expiring in 90 Days" value={data.within90} detail="Includes the next 30 days" icon="calendar" href="/documents?tab=expiring&days=90" />
        <Kpi label="No Documents on File" value={data.missingCount} detail={data.missingCount ? 'Active employees to collect from' : 'Every employee has a document'} icon="users" href="/employees" />
      </div>

      <div className="ph-row">
        <Card title="Needs action" hint="Expired, and expiring within 90 days" action={<CardLink href="/documents?tab=expiring&days=90" />}>
          {data.action.length === 0 ? (
            <Empty>No documents need action.</Empty>
          ) : (
            data.action.map((d) => (
              <div key={d.id} className="ph-who">
                <Avatar name={d.name} />
                <div>
                  <b>{d.name}</b>
                  <span>{d.type} · {shortDate(d.expiry)} {d.expiry.slice(0, 4)}</span>
                </div>
                <Due today={today} expiry={d.expiry} />
              </div>
            ))
          )}
        </Card>
        <QuickActions
          actions={[
            { label: 'Add document', href: '/documents?add=1', icon: 'doc' },
            { label: 'Expired', href: '/documents?tab=expired', icon: 'alert' },
            { label: 'Employees', href: '/employees', icon: 'users' },
            { label: 'My profile', href: '/my-profile', icon: 'gear' },
          ]}
        />
      </div>

      <div className="ph-three">
        <Card title="By document type" action={<Pill>Expired and 90 days</Pill>}>
          {data.byType.length === 0 ? (
            <Empty>Nothing due.</Empty>
          ) : (
            data.byType.map((t) => (
              <Link key={t.name} href="/documents?tab=expiring&days=90" className="ph-line">
                <span className="ph-lic"><Icon name="doc" /></span>
                <span>{t.name}</span>
                <b>{t.count}</b>
              </Link>
            ))
          )}
        </Card>
        <Card title="Coming up" action={<Pill>6 months</Pill>}>
          {data.months.map((m) => (
            <div key={m.month} className="py-1.5">
              <div className="mb-1 flex justify-between text-sm">
                <span>{monthName(m.month)}</span>
                <b>{m.count}</b>
              </div>
              <div className="h-1.5 rounded-full" style={{ background: 'var(--t2)' }}>
                <div className="h-1.5 rounded-full" style={{ width: `${(m.count / most) * 100}%`, background: 'var(--p)' }} />
              </div>
            </div>
          ))}
        </Card>
        <Card title="No documents on file" action={<Pill>{data.missingCount} {data.missingCount === 1 ? 'person' : 'people'}</Pill>}>
          {data.missing.length === 0 ? (
            <Empty>Every active employee has a document.</Empty>
          ) : (
            data.missing.map((e) => (
              <Link key={e.employeeId} href={`/employee-profile/${e.employeeId}`} className="ph-who">
                <Avatar name={e.name} />
                <div>
                  <b>{e.name}</b>
                  <span>{e.code}</span>
                </div>
              </Link>
            ))
          )}
        </Card>
      </div>
    </>
  );
}
