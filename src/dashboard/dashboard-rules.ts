/** Pure date rules behind the home page widgets. All dates are YYYY-MM-DD. */

const at = (s: string) => new Date(`${s}T00:00:00Z`).getTime();
const leap = (y: number) => (y % 4 === 0 && y % 100 !== 0) || y % 400 === 0;

/**
 * The next time a yearly date (birthday, joining day) comes round, counting today.
 * 29 February falls on 28 February in other years.
 */
export function nextAnniversary(original: string, today: string): { date: string; inDays: number; years: number } | null {
  const m = /^(\d{4})-(\d{2})-(\d{2})/.exec(original);
  if (!m || Number.isNaN(at(original.slice(0, 10)))) return null;
  const on = (year: number) => {
    const day = m[2] === '02' && m[3] === '29' && !leap(year) ? '28' : m[3];
    return `${year}-${m[2]}-${day}`;
  };
  let year = Number(today.slice(0, 4));
  if (on(year) < today) year += 1;
  const date = on(year);
  return { date, inDays: Math.round((at(date) - at(today)) / 86_400_000), years: year - Number(m[1]) };
}

export interface TrendRow {
  date: string;
  statusCode: string;
  isPresent: boolean;
  lateMinutes: number;
}
export interface TrendPoint {
  date: string;
  present: number;
  absent: number;
  onLeave: number;
  late: number;
  /** Present out of present + absent + on leave; null when nobody was expected. */
  rate: number | null;
}

const ABSENT = ['ABSENT', 'NOT_FOUND_PRESENT'];

/** One point for every day in the range, including days with no records. */
export function attendanceTrend(rows: TrendRow[], from: string, to: string): TrendPoint[] {
  const points = new Map<string, TrendPoint>();
  for (let t = at(from); t <= at(to); t += 86_400_000) {
    const date = new Date(t).toISOString().slice(0, 10);
    points.set(date, { date, present: 0, absent: 0, onLeave: 0, late: 0, rate: null });
  }
  for (const r of rows) {
    const p = points.get(r.date);
    if (!p) continue;
    if (r.statusCode === 'ON_LEAVE') p.onLeave += 1;
    else if (r.isPresent) {
      p.present += 1;
      if (r.lateMinutes > 0) p.late += 1;
    } else if (ABSENT.includes(r.statusCode)) p.absent += 1;
  }
  for (const p of points.values()) {
    const expected = p.present + p.absent + p.onLeave;
    p.rate = expected ? Math.round((p.present / expected) * 1000) / 10 : null;
  }
  return [...points.values()];
}

/** A request as needed to tell whether it was still waiting on a past day. */
export type Request = { createdAt: Date; decidedAt: Date | null; open: boolean };

/** How many requests were waiting at the end of each of the last `days` days, oldest first. */
export function pendingByDay(requests: Request[], todayStr: string, days = 7): number[] {
  return Array.from({ length: days }, (_, i) => {
    const end = Date.parse(`${todayStr}T23:59:59.999Z`) - (days - 1 - i) * 86_400_000;
    return requests.filter((r) => r.createdAt.getTime() <= end && (r.open || (r.decidedAt !== null && r.decidedAt.getTime() > end))).length;
  });
}
