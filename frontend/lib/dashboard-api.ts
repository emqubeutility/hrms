import { request } from './api';

export interface MineToday {
  attendance: { statusName: string; isPresent: boolean; firstInAt: string | null; lastOutAt: string | null; lateMinutes: number } | null;
  balances: { leaveTypeId: number; name: string; balance: number }[];
  pendingLeave: number;
  nextLeave: { type: string; from: string; to: string; days: number } | null;
  date: string;
}
export interface TeamToday {
  total: number;
  /** On a weekly off or holiday today and not in: not expected, so left out of the rate. */
  offToday: number;
  present: number;
  late: number;
  onLeave: number;
  notYetIn: number;
  leaveWaiting: number;
  correctionsWaiting: number;
  attendanceToApprove: number;
  /** Leave and correction requests waiting at the end of each of the last 7 days. */
  pendingTrend?: number[];
  date: string;
}
export interface ProSummary {
  expired: number;
  within30: number;
  within90: number;
  /** Expired and expiring within 90 days, the oldest date first. */
  action: { id: string; name: string; type: string; expiry: string }[];
  byType: { name: string; count: number }[];
  months: { month: string; count: number }[];
  missingCount: number;
  missing: { employeeId: number; name: string; code: string }[];
}
export interface DashboardSummary {
  today: string;
  role: 'HR' | 'MANAGER' | 'EMPLOYEE' | 'PRO';
  /** Sent only to PRO. */
  pro?: ProSummary;
  mine: MineToday | null;
  team: TeamToday | null;
  hr: { documentsExpired: number; documentsExpiring: number } | null;
  charts: { headcount: { month: string; count: number }[]; departments: { name: string; count: number }[] } | null;
}
export interface NotificationItem {
  id: string;
  kind: string;
  title: string;
  detail: string;
  href: string;
  at: string;
}

export const getDashboard = () => request<DashboardSummary>('/dashboard');
// The header bell and the home page ask at the same moment: share the one request.
let notesInFlight: ReturnType<typeof request<NotificationItem[]>> | null = null;
export const getNotifications = () => {
  notesInFlight ??= request<NotificationItem[]>('/dashboard/notifications').finally(() => {
    notesInFlight = null;
  });
  return notesInFlight;
};

export interface TrendPoint {
  date: string;
  present: number;
  absent: number;
  onLeave: number;
  late: number;
  rate: number | null;
}
export interface Insights {
  exceptions: { from: string; to: string; late: number; missingOut: number; absent: number } | null;
  celebrations: { employeeId: number; name: string; kind: 'BIRTHDAY' | 'ANNIVERSARY'; date: string; inDays: number; years: number | null }[] | null;
  holidays: { date: string; name: string }[];
  outToday: { total: number; people: { id: number; name: string; department: string | null; type: string; until: string }[] } | null;
  leaveBalance: { name: string; left: number; granted: number }[] | null;
  expiringDocuments: { name: string; count: number }[] | null;
  attendanceToday: { employeeId: number; name: string; status: string | null; firstInAt: string | null; lastOutAt: string | null; lateMinutes: number }[] | null;
  onboarding: { newJoiners: number; withoutDocuments: number; confirmationsDue: number } | null;
  activity: { id: string; action: string; label: string; employeeName: string; actorName: string | null; at: string }[] | null;
}
export const getAttendanceTrend = (days: number) => request<{ from: string; to: string; points: TrendPoint[] }>(`/dashboard/attendance-trend?days=${days}`);
export const getInsights = () => request<Insights>('/dashboard/insights');
