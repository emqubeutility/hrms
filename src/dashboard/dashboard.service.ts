import { BadRequestException, Injectable } from '@nestjs/common';
import { Prisma } from '@prisma/client';
import { PrismaService } from '../prisma/prisma.service';
import { CurrentUserPayload } from '../common/decorators/current-user.decorator';
import { HR_USER_TYPES } from '../common/guards/hr-write.guard';
import { UserType } from '../common/constants/user-types';
import { AttendanceService } from '../attendance/attendance.service';
import { RosterService } from '../attendance-setup/roster.service';
import { attendanceTrend, nextAnniversary, pendingByDay } from './dashboard-rules';

const iso = (d: Date) => d.toISOString().slice(0, 10);
const addDays = (s: string, n: number) => iso(new Date(new Date(`${s}T00:00:00Z`).getTime() + n * 86_400_000));
const day = (s: string) => new Date(`${s}T00:00:00Z`);
const num = (d: Prisma.Decimal | number | null) => (d === null ? 0 : Number(d));

export interface NotificationItem {
  id: string;
  kind: 'LEAVE_DECISION' | 'CORRECTION_DECISION' | 'LEAVE_UPCOMING' | 'BALANCE_EXPIRING' | 'APPROVAL_WAITING' | 'DOCUMENT_EXPIRING';
  title: string;
  detail: string;
  href: string;
  at: string;
}

/** Numbers and notices for the home page. Everything is worked out from existing records. */
@Injectable()
export class DashboardService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly attendance: AttendanceService,
    private readonly roster: RosterService,
  ) {}

  private isHr(u: CurrentUserPayload) {
    return HR_USER_TYPES.includes(u.userTypeId);
  }

  private async me(u: CurrentUserPayload) {
    return this.prisma.employee.findUnique({ where: { profileId: u.profileId }, select: { id: true, isActive: true } });
  }

  /** Employees this user looks after: HR sees everyone (within the chosen branches), a manager sees direct reports. */
  private async scope(u: CurrentUserPayload, meId: number | null): Promise<Prisma.EmployeeWhereInput | null> {
    if (this.isHr(u)) {
      const where: Prisma.EmployeeWhereInput = { isActive: true };
      if (u.activeBranchIds) where.branchId = { in: u.activeBranchIds };
      return where;
    }
    if (meId === null) return null;
    const hasReports = await this.prisma.employee.count({ where: { reportingToId: meId, isActive: true } });
    return hasReports ? { reportingToId: meId, isActive: true } : null;
  }

  async summary(u: CurrentUserPayload, todayStr = iso(new Date())) {
    const me = await this.me(u);
    const meId = me?.isActive ? me.id : null;
    const today = day(todayStr);

    // PRO follows documents, not attendance or leave: their home page is its own.
    if (u.userTypeId === UserType.PRO) {
      return { today: todayStr, role: 'PRO', mine: null, team: null, hr: null, charts: null, pro: await this.proNumbers(u, today, todayStr) };
    }

    const mine = meId === null ? null : await this.mineToday(meId, today, todayStr);
    const scope = await this.scope(u, meId);
    const team = scope ? await this.teamToday(scope, today, todayStr) : null;
    const hr = this.isHr(u) ? await this.hrNumbers(u, today, todayStr) : null;
    const charts = scope ? await this.charts(scope, todayStr) : null;
    return { today: todayStr, role: this.isHr(u) ? 'HR' : team ? 'MANAGER' : 'EMPLOYEE', mine, team, hr, charts };
  }

  /** Headcount at the end of each of the last six months, and how people are spread across departments. */
  private async charts(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const people = await this.prisma.employee.findMany({ where: scope, select: { id: true, dateOfJoining: true } });
    const months: { month: string; count: number }[] = [];
    const base = new Date(`${todayStr.slice(0, 7)}-01T00:00:00Z`);
    for (let i = 5; i >= 0; i -= 1) {
      const start = new Date(Date.UTC(base.getUTCFullYear(), base.getUTCMonth() - i, 1));
      const end = new Date(Date.UTC(start.getUTCFullYear(), start.getUTCMonth() + 1, 0, 23, 59, 59));
      months.push({ month: iso(start).slice(0, 7), count: people.filter((p) => p.dateOfJoining <= end).length });
    }
    const sections = await this.prisma.employeeProfileSection.findMany({ where: { sectionKey: 'organization', employeeId: { in: people.map((p) => p.id) } }, select: { employeeId: true, data: true } });
    const byDept = new Map<string, number>();
    const seen = new Set<number>();
    for (const s of sections) {
      seen.add(s.employeeId);
      const dept = (s.data as { department?: unknown } | null)?.department;
      const name = typeof dept === 'string' && dept ? dept : 'Unassigned';
      byDept.set(name, (byDept.get(name) ?? 0) + 1);
    }
    const missing = people.length - seen.size;
    if (missing > 0) byDept.set('Unassigned', (byDept.get('Unassigned') ?? 0) + missing);
    const departments = [...byDept.entries()].map(([name, count]) => ({ name, count })).sort((a, b) => b.count - a.count);
    return { headcount: months, departments };
  }

  private async mineToday(employeeId: number, today: Date, todayStr: string) {
    const [att, credits, types, pending, next] = await Promise.all([
      this.prisma.attendance.findUnique({ where: { employeeId_date: { employeeId, date: today } }, include: { status: { select: { name: true } } } }),
      this.prisma.leaveCredit.findMany({ where: { employeeId, remaining: { gt: 0 }, OR: [{ expiresOn: null }, { expiresOn: { gte: today } }] }, select: { leaveTypeId: true, remaining: true } }),
      this.prisma.leaveType.findMany({ where: { isActive: true, balanceTracking: true }, select: { id: true, name: true }, orderBy: { name: 'asc' } }),
      this.prisma.leaveApplication.count({ where: { employeeId, status: { in: ['PENDING', 'MANAGER_APPROVED'] } } }),
      this.prisma.leaveApplication.findFirst({ where: { employeeId, status: 'APPROVED', toDate: { gte: today } }, orderBy: { fromDate: 'asc' }, include: { leaveType: { select: { name: true } } } }),
    ]);
    const balances = types
      .map((t) => ({ leaveTypeId: t.id, name: t.name, balance: credits.filter((c) => c.leaveTypeId === t.id).reduce((s, c) => s + num(c.remaining), 0) }))
      .filter((b) => b.balance > 0);
    return {
      attendance: att ? { statusName: att.status.name, isPresent: att.isPresent, firstInAt: att.firstInAt, lastOutAt: att.lastOutAt, lateMinutes: att.lateMinutes } : null,
      balances,
      pendingLeave: pending,
      nextLeave: next ? { type: next.leaveType.name, from: iso(next.fromDate), to: iso(next.toDate), days: num(next.totalDays) } : null,
      date: todayStr,
    };
  }

  private async teamToday(scope: Prisma.EmployeeWhereInput, today: Date, todayStr: string) {
    const ids = (await this.prisma.employee.findMany({ where: scope, select: { id: true } })).map((e) => e.id);
    const open = { in: ['PENDING' as const, 'MANAGER_APPROVED' as const] };
    const recent = { gte: day(addDays(todayStr, -7)) };
    const times = { createdAt: true, decidedAt: true, status: true };
    const [leaveHistory, correctionHistory] = await Promise.all([
      this.prisma.leaveApplication.findMany({ where: { employeeId: { in: ids }, OR: [{ status: open }, { decidedAt: recent }] }, select: times }),
      this.prisma.attendanceRegularization.findMany({ where: { employeeId: { in: ids }, OR: [{ status: 'PENDING' }, { decidedAt: recent }] }, select: times }),
    ]);
    const [att, leave, leavePending, correctionsPending, toApprove] = await Promise.all([
      this.prisma.attendance.findMany({ where: { employeeId: { in: ids }, date: today }, select: { employeeId: true, isPresent: true, statusCode: true, lateMinutes: true } }),
      this.prisma.leaveApplication.findMany({ where: { employeeId: { in: ids }, status: 'APPROVED', fromDate: { lte: today }, toDate: { gte: today } }, select: { employeeId: true } }),
      this.prisma.leaveApplication.count({ where: { employeeId: { in: ids }, status: { in: ['PENDING', 'MANAGER_APPROVED'] } } }),
      this.prisma.attendanceRegularization.count({ where: { employeeId: { in: ids }, status: 'PENDING' } }),
      this.prisma.attendance.count({ where: { employeeId: { in: ids }, approvedAt: null, isPresent: true, date: { lt: today } } }),
    ]);
    const onLeave = new Set(leave.map((l) => l.employeeId));
    for (const a of att) if (a.statusCode === 'ON_LEAVE') onLeave.add(a.employeeId);
    const present = att.filter((a) => a.isPresent && !onLeave.has(a.employeeId));
    const accounted = new Set([...present.map((a) => a.employeeId), ...onLeave]);
    // People whose weekly off or holiday it is today and who did not come in: they are not expected, so they stay out of the rate.
    // Worked out per person, so it is skipped for a very large scope.
    let offToday = 0;
    if (ids.length <= 500) {
      for (const id of ids) {
        if (accounted.has(id)) continue;
        try {
          const { day } = await this.attendance.dayInfo(id, todayStr, null);
          if (day.holiday || day.roster.isWeeklyOff) offToday += 1;
        } catch {
          /* no roster information: treat as expected */
        }
      }
    }
    return {
      total: ids.length,
      offToday,
      present: present.length,
      late: present.filter((a) => a.lateMinutes > 0).length,
      onLeave: onLeave.size,
      notYetIn: ids.filter((i) => !accounted.has(i)).length,
      leaveWaiting: leavePending,
      correctionsWaiting: correctionsPending,
      attendanceToApprove: toApprove,
      pendingTrend: pendingByDay(
        [...leaveHistory, ...correctionHistory].map((r) => ({ createdAt: r.createdAt, decidedAt: r.decidedAt, open: r.status === 'PENDING' || r.status === 'MANAGER_APPROVED' })),
        todayStr,
      ),
      date: todayStr,
    };
  }

  private async hrNumbers(u: CurrentUserPayload, today: Date, todayStr: string) {
    const base: Prisma.DocumentWhereInput = { isActive: true, documentType: { hasExpiry: true } };
    if (u.activeBranchIds) base.profile = { employee: { branchId: { in: u.activeBranchIds } } };
    const [expired, expiring] = await Promise.all([
      this.prisma.document.count({ where: { ...base, expiryDate: { lt: today } } }),
      this.prisma.document.count({ where: { ...base, expiryDate: { gte: today, lte: day(addDays(todayStr, 30)) } } }),
    ]);
    return { documentsExpired: expired, documentsExpiring: expiring };
  }

  /** PRO home page: documents to renew and who has none on file, within the chosen branches. */
  private async proNumbers(u: CurrentUserPayload, today: Date, todayStr: string) {
    const inBranch: Prisma.EmployeeWhereInput = u.activeBranchIds ? { branchId: { in: u.activeBranchIds } } : {};
    // Same rule as the Expired and Expiring soon tabs of Documents, so the numbers agree.
    const base: Prisma.DocumentWhereInput = { isActive: true, ...(u.activeBranchIds ? { profile: { employee: inBranch } } : {}) };
    const monthStart = (n: number) => new Date(Date.UTC(today.getUTCFullYear(), today.getUTCMonth() + n, 1));
    const withoutDocs: Prisma.EmployeeWhereInput = { ...inBranch, isActive: true, profile: { documents: { none: { isActive: true } } } };
    const [dated, missingCount, missing] = await Promise.all([
      this.prisma.document.findMany({
        where: { ...base, expiryDate: { not: null, lt: monthStart(6) > day(addDays(todayStr, 91)) ? monthStart(6) : day(addDays(todayStr, 91)) } },
        orderBy: { expiryDate: 'asc' },
        select: { id: true, documentTitle: true, expiryDate: true, documentType: { select: { name: true } }, profile: { select: { name: true, lastName: true } } },
      }),
      this.prisma.employee.count({ where: withoutDocs }),
      this.prisma.employee.findMany({ where: withoutDocs, take: 5, orderBy: { dateOfJoining: 'desc' }, select: { id: true, employeeCode: true, profile: { select: { name: true, lastName: true } } } }),
    ]);
    const fullName = (p: { name: string; lastName: string | null }) => [p.name, p.lastName].filter(Boolean).join(' ');
    const rows = dated.map((d) => ({ id: String(d.id), name: fullName(d.profile), type: d.documentType.name, expiry: iso(d.expiryDate as Date) }));
    const until = (n: number) => addDays(todayStr, n);
    const due = rows.filter((r) => r.expiry <= until(90));
    const byType = new Map<string, number>();
    for (const r of due) byType.set(r.type, (byType.get(r.type) ?? 0) + 1);
    return {
      expired: rows.filter((r) => r.expiry < todayStr).length,
      within30: rows.filter((r) => r.expiry >= todayStr && r.expiry <= until(30)).length,
      within90: rows.filter((r) => r.expiry >= todayStr && r.expiry <= until(90)).length,
      action: due.slice(0, 8),
      byType: [...byType.entries()].map(([name, count]) => ({ name, count })).sort((a, b) => b.count - a.count).slice(0, 6),
      months: Array.from({ length: 6 }, (_, i) => {
        const month = iso(monthStart(i)).slice(0, 7);
        return { month, count: rows.filter((r) => r.expiry >= todayStr && r.expiry.startsWith(month)).length };
      }),
      missingCount,
      missing: missing.map((e) => ({ employeeId: e.id, name: fullName(e.profile), code: e.employeeCode })),
    };
  }

  /* ------------------------------------------------------------------ attendance trend */

  /** Day-by-day attendance for the people the caller looks after, or for the caller alone. */
  async trend(u: CurrentUserPayload, days: number, todayStr = iso(new Date())) {
    if (![7, 30, 90, 180].includes(days)) throw new BadRequestException('days must be 7, 30, 90 or 180');
    const me = await this.me(u);
    const meId = me?.isActive ? me.id : null;
    const scope = await this.scope(u, meId);
    const from = addDays(todayStr, 1 - days);
    if (!scope && meId === null) return { from, to: todayStr, points: attendanceTrend([], from, todayStr) };
    const rows = await this.prisma.attendance.findMany({
      where: { date: { gte: day(from), lte: day(todayStr) }, ...(scope ? { employee: scope } : { employeeId: meId as number }) },
      select: { date: true, statusCode: true, isPresent: true, lateMinutes: true },
    });
    return { from, to: todayStr, points: attendanceTrend(rows.map((r) => ({ ...r, date: iso(r.date) })), from, todayStr) };
  }

  /* ------------------------------------------------------------------ insights */

  /**
   * The secondary widgets of the home page. Each part is null when the caller may not see it:
   * exceptions and celebrations need people to look after, onboarding and activity are HR only.
   */
  async insights(u: CurrentUserPayload, todayStr = iso(new Date())) {
    const me = await this.me(u);
    const meId = me?.isActive ? me.id : null;
    const scope = await this.scope(u, meId);
    const hr = this.isHr(u);
    const [exceptions, celebrations, holidays, onboarding, activity, outToday, leaveBalance, expiringDocuments, attendanceToday] = await Promise.all([
      scope ? this.exceptions(scope, todayStr) : null,
      scope ? this.celebrations(scope, todayStr) : null,
      this.holidays(u, meId, todayStr),
      hr && scope ? this.onboarding(scope, todayStr) : null,
      hr ? this.activity(u) : null,
      scope ? this.outToday(scope, todayStr) : null,
      scope ? this.leaveBalance(scope, todayStr) : null,
      hr ? this.expiringDocuments(u, todayStr) : null,
      scope ? this.attendanceToday(scope, todayStr) : null,
    ]);
    return { exceptions, celebrations, holidays, onboarding, activity, outToday, leaveBalance, expiringDocuments, attendanceToday };
  }

  /** Each person's attendance today: those who came in first, earliest first, then the rest by name. */
  private async attendanceToday(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const people = await this.prisma.employee.findMany({
      where: scope,
      select: {
        id: true,
        profile: { select: { name: true, lastName: true } },
        attendance: { where: { date: day(todayStr) }, select: { firstInAt: true, lastOutAt: true, lateMinutes: true, status: { select: { name: true } } } },
      },
    });
    return people
      .map((p) => {
        const a = p.attendance[0];
        return {
          employeeId: p.id,
          name: [p.profile.name, p.profile.lastName].filter(Boolean).join(' '),
          status: a?.status.name ?? null,
          firstInAt: a?.firstInAt?.toISOString() ?? null,
          lastOutAt: a?.lastOutAt?.toISOString() ?? null,
          lateMinutes: a?.lateMinutes ?? 0,
        };
      })
      .sort((a, b) => (a.firstInAt ?? '~').localeCompare(b.firstInAt ?? '~') || a.name.localeCompare(b.name));
  }

  /** Who is on approved leave today. */
  private async outToday(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const rows = await this.prisma.leaveApplication.findMany({
      where: { employee: scope, status: 'APPROVED', fromDate: { lte: day(todayStr) }, toDate: { gte: day(todayStr) } },
      orderBy: { toDate: 'asc' },
      select: {
        id: true,
        toDate: true,
        leaveType: { select: { name: true } },
        employee: { select: { profile: { select: { name: true, lastName: true } }, profileSections: { where: { sectionKey: 'organization' }, select: { data: true } } } },
      },
    });
    return {
      total: rows.length,
      people: rows.slice(0, 4).map((r) => {
        const dept = (r.employee.profileSections[0]?.data as { department?: unknown } | undefined)?.department;
        return {
          id: r.id,
          name: [r.employee.profile.name, r.employee.profile.lastName].filter(Boolean).join(' '),
          department: typeof dept === 'string' && dept ? dept : null,
          type: r.leaveType.name,
          until: iso(r.toDate),
        };
      }),
    };
  }

  /** Average days left and days granted per employee who holds that leave type. */
  private async leaveBalance(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const credits = await this.prisma.leaveCredit.findMany({
      where: { employee: scope, leaveType: { isActive: true, balanceTracking: true }, OR: [{ expiresOn: null }, { expiresOn: { gte: day(todayStr) } }] },
      select: { employeeId: true, quantity: true, remaining: true, leaveType: { select: { name: true } } },
    });
    const byType = new Map<string, { granted: number; left: number; people: Set<number> }>();
    for (const c of credits) {
      const t = byType.get(c.leaveType.name) ?? { granted: 0, left: 0, people: new Set<number>() };
      t.granted += num(c.quantity);
      t.left += num(c.remaining);
      t.people.add(c.employeeId);
      byType.set(c.leaveType.name, t);
    }
    const average = (n: number, people: number) => Math.round((n / people) * 10) / 10;
    return [...byType.entries()]
      .map(([name, t]) => ({ name, left: average(t.left, t.people.size), granted: average(t.granted, t.people.size) }))
      .sort((a, b) => b.granted - a.granted)
      .slice(0, 4);
  }

  /** Documents expiring in the next 30 days, counted by document type. */
  private async expiringDocuments(u: CurrentUserPayload, todayStr: string) {
    const where: Prisma.DocumentWhereInput = { isActive: true, documentType: { hasExpiry: true }, expiryDate: { gte: day(todayStr), lte: day(addDays(todayStr, 30)) } };
    if (u.activeBranchIds) where.profile = { employee: { branchId: { in: u.activeBranchIds } } };
    const rows = await this.prisma.document.findMany({ where, select: { documentType: { select: { name: true } } } });
    const byType = new Map<string, number>();
    for (const r of rows) byType.set(r.documentType.name, (byType.get(r.documentType.name) ?? 0) + 1);
    return [...byType.entries()].map(([name, count]) => ({ name, count })).sort((a, b) => b.count - a.count).slice(0, 4);
  }

  /** Counts for the last seven days. "Missing check-out" leaves today out: the day is still running. */
  private async exceptions(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const from = addDays(todayStr, -6);
    const yesterday = addDays(todayStr, -1);
    const [late, missingOut, absent] = await Promise.all([
      this.prisma.attendance.count({ where: { employee: scope, date: { gte: day(from), lte: day(todayStr) }, lateMinutes: { gt: 0 } } }),
      this.prisma.attendance.count({ where: { employee: scope, date: { gte: day(from), lte: day(yesterday) }, firstInAt: { not: null }, lastOutAt: null } }),
      this.prisma.attendance.count({ where: { employee: scope, date: { gte: day(from), lte: day(todayStr) }, statusCode: { in: ['ABSENT', 'NOT_FOUND_PRESENT'] } } }),
    ]);
    return { from, to: todayStr, late, missingOut, absent };
  }

  /** Birthdays and work anniversaries in the next 30 days. The birth year and age are never sent. */
  private async celebrations(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const people = await this.prisma.employee.findMany({
      where: scope,
      select: { id: true, dateOfJoining: true, profile: { select: { name: true, lastName: true } }, profileSections: { where: { sectionKey: 'personal' }, select: { data: true } } },
    });
    const out: { employeeId: number; name: string; kind: 'BIRTHDAY' | 'ANNIVERSARY'; date: string; inDays: number; years: number | null }[] = [];
    for (const p of people) {
      const name = [p.profile.name, p.profile.lastName].filter(Boolean).join(' ');
      const dob = (p.profileSections[0]?.data as { dateOfBirth?: unknown } | undefined)?.dateOfBirth;
      const birthday = typeof dob === 'string' ? nextAnniversary(dob, todayStr) : null;
      if (birthday && birthday.inDays <= 30) out.push({ employeeId: p.id, name, kind: 'BIRTHDAY', date: birthday.date, inDays: birthday.inDays, years: null });
      const joined = nextAnniversary(iso(p.dateOfJoining), todayStr);
      if (joined && joined.inDays <= 30 && joined.years > 0) out.push({ employeeId: p.id, name, kind: 'ANNIVERSARY', date: joined.date, inDays: joined.inDays, years: joined.years });
    }
    return out.sort((a, b) => a.inDays - b.inDays || a.name.localeCompare(b.name)).slice(0, 8);
  }

  /** Upcoming holidays: HR sees the calendars of their branches, everyone else the ones that apply to them. */
  private async holidays(u: CurrentUserPayload, meId: number | null, todayStr: string) {
    if (this.isHr(u)) {
      const rows = await this.prisma.holiday.findMany({
        where: {
          date: { gte: day(todayStr), lte: day(addDays(todayStr, 90)) },
          calendar: { isActive: true, ...(u.activeBranchIds ? { OR: [{ branchId: null }, { branchId: { in: u.activeBranchIds } }] } : {}) },
        },
        orderBy: { date: 'asc' },
        take: 30,
        select: { date: true, name: true },
      });
      const unique = new Map(rows.map((h) => [`${iso(h.date)}|${h.name}`, { date: iso(h.date), name: h.name }]));
      return [...unique.values()].slice(0, 5);
    }
    if (meId === null) return [];
    try {
      const { days } = await this.roster.resolveRange(meId, todayStr, addDays(todayStr, 61));
      return days.flatMap((d) => (d.holiday ? [{ date: d.date, name: d.holiday.name }] : [])).slice(0, 5);
    } catch {
      return [];
    }
  }

  private async onboarding(scope: Prisma.EmployeeWhereInput, todayStr: string) {
    const joinedSince: Prisma.EmployeeWhereInput = { AND: [scope, { dateOfJoining: { gte: day(addDays(todayStr, -30)) } }] };
    const [newJoiners, withoutDocuments, confirmationsDue] = await Promise.all([
      this.prisma.employee.count({ where: joinedSince }),
      this.prisma.employee.count({ where: { AND: [joinedSince, { profile: { documents: { none: { isActive: true } } } }] } }),
      this.prisma.employee.count({ where: { AND: [scope, { dateOfConfirmation: { gte: day(todayStr), lte: day(addDays(todayStr, 30)) } }] } }),
    ]);
    return { newJoiners, withoutDocuments, confirmationsDue };
  }

  /** The latest HR changes from the audit log, limited to employees in the caller's branches. */
  private async activity(u: CurrentUserPayload) {
    const LABEL: Record<string, string> = {
      EMPLOYEE_CREATED: 'Employee added',
      'employee_profile.section_saved': 'Profile updated',
      LEAVE_APPROVED: 'Leave approved',
      LEAVE_MANAGER_APPROVED: 'Leave approved by manager',
      LEAVE_REJECTED: 'Leave rejected',
      ATTENDANCE_EDITED: 'Attendance updated',
    };
    const logs = await this.prisma.auditLog.findMany({ where: { action: { in: Object.keys(LABEL) } }, orderBy: { createdAt: 'desc' }, take: 60 });
    const applicationIds = logs.filter((l) => l.entityType === 'LeaveApplication').map((l) => Number(l.entityId));
    const applications = await this.prisma.leaveApplication.findMany({ where: { id: { in: applicationIds } }, select: { id: true, employeeId: true } });
    const byApplication = new Map(applications.map((a) => [a.id, a.employeeId]));
    const subject = (l: (typeof logs)[number]) => {
      if (l.entityType === 'LeaveApplication') return byApplication.get(Number(l.entityId));
      if (l.entityType === 'Attendance') return Number((l.metadata as { employeeId?: number } | null)?.employeeId) || undefined;
      return Number(l.entityId) || undefined;
    };
    const ids = [...new Set(logs.map(subject).filter((i): i is number => !!i))];
    const employees = await this.prisma.employee.findMany({
      where: { id: { in: ids }, ...(u.activeBranchIds ? { branchId: { in: u.activeBranchIds } } : {}) },
      select: { id: true, profile: { select: { name: true, lastName: true } } },
    });
    const names = new Map(employees.map((e) => [e.id, [e.profile.name, e.profile.lastName].filter(Boolean).join(' ')]));
    const actors = await this.prisma.profile.findMany({
      where: { id: { in: logs.map((l) => l.actorProfileId).filter((i): i is number => i !== null) } },
      select: { id: true, name: true, lastName: true },
    });
    const actorNames = new Map(actors.map((a) => [a.id, [a.name, a.lastName].filter(Boolean).join(' ')]));
    return logs
      .flatMap((l) => {
        const id = subject(l);
        const name = id ? names.get(id) : undefined;
        if (!name) return [];
        return [{ id: String(l.id), action: l.action, label: LABEL[l.action], employeeName: name, actorName: l.actorProfileId ? actorNames.get(l.actorProfileId) ?? null : null, at: l.createdAt.toISOString() }];
      })
      .slice(0, 7);
  }

  /* ------------------------------------------------------------------ notifications */

  async notifications(u: CurrentUserPayload, todayStr = iso(new Date())): Promise<NotificationItem[]> {
    const me = await this.me(u);
    const meId = me?.isActive ? me.id : null;
    const today = day(todayStr);
    const since = new Date(Date.now() - 14 * 86_400_000);
    const nowIso = new Date().toISOString();
    const out: NotificationItem[] = [];

    if (meId !== null) {
      const [decided, corrections, upcoming, expiring] = await Promise.all([
        this.prisma.leaveApplication.findMany({ where: { employeeId: meId, status: { in: ['APPROVED', 'REJECTED'] }, decidedAt: { gte: since } }, include: { leaveType: { select: { name: true } } }, orderBy: { decidedAt: 'desc' }, take: 10 }),
        this.prisma.attendanceRegularization.findMany({ where: { employeeId: meId, status: { in: ['APPROVED', 'REJECTED'] }, decidedAt: { gte: since } }, orderBy: { decidedAt: 'desc' }, take: 10 }),
        this.prisma.leaveApplication.findMany({ where: { employeeId: meId, status: 'APPROVED', fromDate: { gte: today, lte: day(addDays(todayStr, 3)) } }, include: { leaveType: { select: { name: true } } }, take: 5 }),
        this.prisma.leaveCredit.findMany({ where: { employeeId: meId, remaining: { gt: 0 }, expiresOn: { gte: today, lte: day(addDays(todayStr, 14)) } }, include: { leaveType: { select: { name: true } } }, take: 5 }),
      ]);
      for (const a of decided) {
        const range = a.toDate.getTime() !== a.fromDate.getTime() ? `${iso(a.fromDate)} to ${iso(a.toDate)}` : iso(a.fromDate);
        out.push({ id: `leave-${a.id}`, kind: 'LEAVE_DECISION', title: `${a.leaveType.name} ${a.status === 'APPROVED' ? 'approved' : 'rejected'}`, detail: `${range}${a.decisionNote ? ` · ${a.decisionNote}` : ''}`, href: '/leave/my', at: (a.decidedAt ?? a.createdAt).toISOString() });
      }
      for (const r of corrections) out.push({ id: `corr-${r.id}`, kind: 'CORRECTION_DECISION', title: `Attendance correction ${r.status === 'APPROVED' ? 'approved' : 'rejected'}`, detail: `${iso(r.date)}${r.decisionNote ? ` · ${r.decisionNote}` : ''}`, href: '/attendance/my', at: (r.decidedAt ?? r.createdAt).toISOString() });
      for (const a of upcoming) out.push({ id: `soon-${a.id}`, kind: 'LEAVE_UPCOMING', title: `${a.leaveType.name} starts ${iso(a.fromDate)}`, detail: `${num(a.totalDays)} day${num(a.totalDays) === 1 ? '' : 's'}`, href: '/leave/my', at: nowIso });
      for (const c of expiring) out.push({ id: `exp-${c.id}`, kind: 'BALANCE_EXPIRING', title: `${num(c.remaining)} day${num(c.remaining) === 1 ? '' : 's'} of ${c.leaveType.name} expire ${iso(c.expiresOn as Date)}`, detail: 'Use them before they lapse', href: '/leave/my', at: nowIso });
    }

    const scope = await this.scope(u, meId);
    if (scope) {
      const ids = (await this.prisma.employee.findMany({ where: scope, select: { id: true } })).map((e) => e.id);
      const [leaveWaiting, corrWaiting] = await Promise.all([
        this.prisma.leaveApplication.count({ where: { employeeId: { in: ids }, status: { in: ['PENDING', 'MANAGER_APPROVED'] } } }),
        this.prisma.attendanceRegularization.count({ where: { employeeId: { in: ids }, status: 'PENDING' } }),
      ]);
      if (leaveWaiting) out.push({ id: 'wait-leave', kind: 'APPROVAL_WAITING', title: `${leaveWaiting} leave request${leaveWaiting === 1 ? '' : 's'} waiting`, detail: 'Waiting for your decision', href: '/leave/team', at: nowIso });
      if (corrWaiting) out.push({ id: 'wait-corr', kind: 'APPROVAL_WAITING', title: `${corrWaiting} attendance correction${corrWaiting === 1 ? '' : 's'} waiting`, detail: 'Waiting for your decision', href: '/attendance/corrections', at: nowIso });
    }
    if (this.isHr(u) || u.userTypeId === UserType.PRO) {
      const h = await this.hrNumbers(u, today, todayStr);
      if (h.documentsExpiring || h.documentsExpired) out.push({ id: 'docs', kind: 'DOCUMENT_EXPIRING', title: `${h.documentsExpired} expired, ${h.documentsExpiring} expiring documents`, detail: 'Expiring within 30 days', href: h.documentsExpired ? '/documents?tab=expired' : '/documents?tab=expiring', at: nowIso });
    }
    if (u.userTypeId === UserType.SystemAdmin) {
      const lic = await this.prisma.systemConfiguration.findUnique({ where: { name: 'Trade Licence Expiry Date' }, select: { value: true } });
      if (lic?.value && /^\d{4}-\d{2}-\d{2}$/.test(lic.value)) {
        const days = Math.round((day(lic.value).getTime() - today.getTime()) / 86_400_000);
        if (days <= 60) out.push({ id: 'licence', kind: 'DOCUMENT_EXPIRING', title: days < 0 ? `Trade licence expired on ${lic.value}` : days === 0 ? 'Trade licence expires today' : `Trade licence expires in ${days} day${days === 1 ? '' : 's'} (${lic.value})`, detail: 'Renew it and update the date in System settings, Company', href: '/system-settings', at: nowIso });
      }
    }
    return out.sort((a, b) => b.at.localeCompare(a.at));
  }
}
