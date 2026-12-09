import { attendanceTrend, nextAnniversary, pendingByDay } from './dashboard-rules';

describe('nextAnniversary', () => {
  it('counts today as the next occurrence', () => {
    expect(nextAnniversary('1990-12-08', '2026-12-08')).toEqual({ date: '2026-12-08', inDays: 0, years: 36 });
  });
  it('moves to next year once the day has passed', () => {
    expect(nextAnniversary('2020-01-05', '2026-12-30')).toEqual({ date: '2027-01-05', inDays: 6, years: 7 });
  });
  it('puts 29 February on 28 February in other years', () => {
    expect(nextAnniversary('2000-02-29', '2027-02-01')?.date).toBe('2027-02-28');
  });
  it('ignores values that are not dates', () => {
    expect(nextAnniversary('', '2026-12-08')).toBeNull();
    expect(nextAnniversary('not a date', '2026-12-08')).toBeNull();
  });
});

describe('attendanceTrend', () => {
  it('counts each day and leaves empty days without a rate', () => {
    const points = attendanceTrend(
      [
        { date: '2026-12-01', statusCode: 'PRESENT', isPresent: true, lateMinutes: 5 },
        { date: '2026-12-01', statusCode: 'ABSENT', isPresent: false, lateMinutes: 0 },
        { date: '2026-12-01', statusCode: 'ON_LEAVE', isPresent: false, lateMinutes: 0 },
        { date: '2026-12-01', statusCode: 'PRESENT', isPresent: true, lateMinutes: 0 },
      ],
      '2026-12-01',
      '2026-12-02',
    );
    expect(points[0]).toEqual({ date: '2026-12-01', present: 2, absent: 1, onLeave: 1, late: 1, rate: 50 });
    expect(points[1].rate).toBeNull();
  });
});

describe('pendingByDay', () => {
  const at = (d: string) => new Date(`${d}T09:00:00Z`);

  it('counts what was still waiting at the end of each day', () => {
    const rows = [
      { createdAt: at('2026-12-07'), decidedAt: null, open: true },
      { createdAt: at('2026-12-07'), decidedAt: at('2026-12-09'), open: false },
      { createdAt: at('2026-12-01'), decidedAt: null, open: false },
    ];
    expect(pendingByDay(rows, '2026-12-09', 4)).toEqual([0, 2, 2, 1]);
  });
});
