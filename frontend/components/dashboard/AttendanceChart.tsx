import React from 'react';
import { TrendPoint } from '../../lib/dashboard-api';
import { Empty, shortDate } from './ui';

export type ChartRange = 'week' | 'half';

const pct = (n: number, of: number) => (of ? Math.round((n / of) * 100) : 0);

/** Week: one pair of bars a day. Half year: one pair a month. */
function toBars(points: TrendPoint[], range: ChartRange) {
  const groups = new Map<string, TrendPoint[]>();
  for (const p of points) {
    const key = range === 'week' ? p.date : p.date.slice(0, 7);
    groups.set(key, [...(groups.get(key) ?? []), p]);
  }
  // 180 days can touch seven months; keep the latest six.
  return [...groups.entries()].slice(range === 'week' ? -7 : -6).map(([key, days]) => {
    const sum = (k: 'present' | 'onLeave' | 'absent') => days.reduce((s, p) => s + p[k], 0);
    const expected = sum('present') + sum('onLeave') + sum('absent');
    const date = new Date(`${days[0].date}T00:00:00Z`);
    return {
      key,
      label: date.toLocaleDateString('en-GB', range === 'week' ? { weekday: 'short', timeZone: 'UTC' } : { month: 'short', timeZone: 'UTC' }),
      title: range === 'week' ? shortDate(key) : date.toLocaleDateString('en-GB', { month: 'long', year: 'numeric', timeZone: 'UTC' }),
      expected,
      present: pct(sum('present'), expected),
      onLeave: pct(sum('onLeave'), expected),
    };
  });
}

export default function AttendanceChart({ points, range }: { points: TrendPoint[]; range: ChartRange }) {
  const bars = toBars(points, range);
  if (bars.every((b) => b.expected === 0)) return <Empty>No attendance records in this period.</Empty>;
  return (
    <div>
      <div className="ph-bars">
        {bars.map((b) => (
          <div key={b.key} className="ph-col" role="img" aria-label={b.expected ? `${b.title}: ${b.present}% present, ${b.onLeave}% on leave` : `${b.title}: no records`} title={b.expected ? `${b.title}: ${b.present}% present, ${b.onLeave}% on leave` : `${b.title}: no records`}>
            <i style={{ height: `${b.present}%` }} />
            <i style={{ height: `${b.onLeave}%` }} />
          </div>
        ))}
      </div>
      <div className="ph-labels" aria-hidden="true">
        {bars.map((b) => <span key={b.key}>{b.label}</span>)}
      </div>
      <div className="ph-legend">
        <span><em style={{ background: 'var(--p)' }} />Present %</span>
        <span><em style={{ background: 'var(--s3)' }} />On leave %</span>
      </div>
    </div>
  );
}
