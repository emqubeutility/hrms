import { API_BASE_URL, getAccessToken, request } from './api';

export interface LeaveType {
  id: number;
  code: string;
  name: string;
  isPaid: boolean;
  balanceTracking: boolean;
  accrual: 'NONE' | 'ANNUAL' | 'MONTHLY';
  annualDays: string | number;
  allowHalfDay: boolean;
  allowNegative: boolean;
  requiresDocument: boolean;
  documentAfterDays: number;
  maxDaysPerRequest: number | null;
  isSandwichEligible: boolean;
  requiresApproval: boolean;
  isEncashable: boolean;
  excludeWeeklyOffs: boolean;
  excludeHolidays: boolean;
  resetBalance: boolean;
  carryForwardType: 'NONE' | 'CARRY_FORWARD';
  /** What carrying forward means per Employee Category. */
  carryForwardRules: CarryRule[];
  genderRestriction: string | null;
  maxTimesInService: number | null;
  eventWindowMonths: number | null;
  eventLabel: string | null;
  payPercent: number;
  /** Leave type ids whose balance must be used up before this one is available. */
  unlockAfterTypeIds: number[];
  /** Choices offered when applying (for example the relationship), each with its longest leave. */
  variants: { label: string; maxDays: number }[];
  variantLabel: string | null;
  /** Month (1-12) this type's calendar starts in; null = the company leave year. */
  calendarStartMonth: number | null;
  isCompOff: boolean;
  isActive: boolean;
  /** Country.isoCode values this type applies to. Empty = every country. */
  countryCodes: string[];
}
export interface CarryRule {
  /** Employee Category text; empty = everyone else. */
  category: string;
  action: 'KEEP' | 'UNPAID_LEAVE' | 'LEAVE_SALARY' | 'LAPSE';
  targetLeaveTypeId?: number | null;
}
export type LeaveTypePayload = Omit<LeaveType, 'id'>;

export interface LeaveSettings {
  sandwichEnabled: boolean;
  sandwichWeeklyOffs: boolean;
  sandwichHolidays: boolean;
  sandwichRequireBothSides: boolean;
  leaveYearStartMonth: number;
  compOffEnabled: boolean;
  compOffCreditDays: string | number;
  compOffExpiryDays: number | null;
  compOffMinWorkedMinutes: number;
}

export interface LeaveBalance {
  leaveTypeId: number;
  code: string;
  name: string;
  isPaid: boolean;
  balanceTracking: boolean;
  balance: number;
  pending: number;
  available: number;
  nextExpiry: string | null;
}

export interface CalcDay {
  date: string;
  kind: 'WORKING' | 'WEEKLY_OFF' | 'HOLIDAY';
  days: number;
  reason: 'LEAVE' | 'HALF_DAY' | 'OFF_NOT_COUNTED' | 'SANDWICH_WEEKLY_OFF' | 'SANDWICH_HOLIDAY';
}

export interface LeavePreview {
  requestedDays: number;
  sandwichDays: number;
  totalDays: number;
  days: CalcDay[];
  leaveType: { id: number; name: string; isPaid: boolean };
  /** false = the leave is approved the moment it is sent. */
  requiresApproval?: boolean;
  available: number | null;
  enough: boolean;
  warnings: string[];
}

export interface LeaveApplication {
  id: number;
  employeeId: number;
  employeeCode: string;
  employeeName: string;
  /** From the Organization section; null when not set. */
  department?: string | null;
  leaveType: { id: number; code: string; name: string; isPaid: boolean };
  fromDate: string;
  toDate: string;
  halfDayPart: string | null;
  requestedDays: number;
  sandwichDays: number;
  totalDays: number;
  /** PENDING: waiting for the manager. MANAGER_APPROVED: the manager approved, waiting for HR to confirm. */
  status: 'PENDING' | 'MANAGER_APPROVED' | 'APPROVED' | 'REJECTED' | 'CANCELLED';
  reason: string | null;
  decisionNote: string | null;
  managerNote?: string | null;
  managerDecidedAt?: string | null;
  createdAt: string;
  calculation: CalcDay[];
  /** A supporting document (for example a medical certificate) is attached. */
  variant: string | null;
  hasAttachment: boolean;
  attachmentName: string | null;
  /** Every supporting document of the leave. */
  attachments: LeaveDocument[];
}

export interface LeaveDocument {
  id: number;
  name: string;
}

export interface LedgerRow {
  id: number;
  kind: string;
  days: number;
  leaveType: string;
  note: string | null;
  createdAt: string;
}

export interface LeaveRequestPayload {
  leaveTypeId: number;
  fromDate: string;
  toDate: string;
  halfDayPart?: 'FIRST' | 'SECOND';
  eventDate?: string;
  variant?: string;
  reason?: string;
}

const json = (b: unknown) => JSON.stringify(b);

export const getLeaveTypes = () => request<LeaveType[]>('/leave/types');
/** Apply for leave: only the types that apply to my own country. */
export const getMyLeaveTypes = () => request<LeaveType[]>('/leave/types?scope=mine');
/** The types that can be chosen while editing this application. */
export const getEditTypes = (applicationId: number) => request<LeaveType[]>(`/leave/applications/${applicationId}/types`);
export const getMyBalances = () => request<LeaveBalance[]>('/leave/balances');
export interface CompOffRow {
  id: number;
  employeeId: number;
  employeeCode: string;
  employeeName: string;
  leaveType: string;
  /** The day that was worked. */
  workedOn: string | null;
  creditedOn: string;
  expiresOn: string | null;
  daysLeft: number | null;
  quantity: number;
  used: number;
  remaining: number;
  lost: number;
  state: 'ACTIVE' | 'EXPIRING' | 'USED' | 'EXPIRED';
}
export const getCompOff = (scope: 'me' | 'team') => request<CompOffRow[]>(`/leave/comp-off?scope=${scope}`);
export const getBalancesOf = (employeeId: number) => request<LeaveBalance[]>(`/leave/balances/${employeeId}`);
export const previewLeave = (p: LeaveRequestPayload, editing?: number) => request<LeavePreview>(`/leave/preview${editing ? `?editing=${editing}` : ''}`, { method: 'POST', body: json(p) });
export const applyLeave = (p: LeaveRequestPayload) => request<LeaveApplication>('/leave/applications', { method: 'POST', body: json(p), silent: true });
/** Edits a leave that is still waiting for a decision (the server checks it again). */
export const updateLeave = (id: number, p: LeaveRequestPayload) => request<LeaveApplication>(`/leave/applications/${id}`, { method: 'PUT', body: json(p), silent: true });
export interface MyLeaveFilters {
  status?: string;
  leaveTypeId?: string;
  from?: string;
  to?: string;
}
export const getMyLeave = (f: MyLeaveFilters = {}) => {
  const q = new URLSearchParams();
  for (const [k, v] of Object.entries(f)) if (v) q.set(k, v);
  const text = q.toString();
  return request<LeaveApplication[]>('/leave/applications/me' + (text ? '?' + text : ''));
};
export const getTeamLeave = (status?: string) => request<LeaveApplication[]>(`/leave/applications/team${status ? `?status=${status}` : ''}`);
export const decideLeave = (id: number, approve: boolean, note?: string) => request<null>(`/leave/applications/${id}/decision`, { method: 'PUT', body: json({ approve, note }) });
export const cancelLeave = (id: number) => request<null>(`/leave/applications/${id}/cancel`, { method: 'PUT' });
export const getLeaveCalendar = (from: string, to: string, scope: 'me' | 'team') => request<LeaveApplication[]>(`/leave/calendar?from=${from}&to=${to}&scope=${scope}`);
export const getLedger = (employeeId?: number) => request<LedgerRow[]>(`/leave/ledger${employeeId ? `?employeeId=${employeeId}` : ''}`);
export interface GroupTarget {
  scope: 'BRANCH' | 'COUNTRY' | 'COMPANY' | 'SITE';
  branchId?: number;
  siteId?: number;
  countryCode?: string;
}
export const getGroupCount = (t: GroupTarget) =>
  request<{ count: number }>(`/leave/adjust-group/count?scope=${t.scope}${t.branchId ? `&branchId=${t.branchId}` : ''}${t.siteId ? `&siteId=${t.siteId}` : ''}${t.countryCode ? `&countryCode=${encodeURIComponent(t.countryCode)}` : ''}`);
export const adjustGroup = (p: GroupTarget & { leaveTypeId: number; days: number; note: string; expiresOn?: string }) =>
  request<{ total: number; done: number; failed: { employeeId: number; code: string; reason: string }[] }>('/leave/adjust-group', { method: 'POST', silent: true, body: json(p) });
export const adjustBalance = (p: { employeeId: number; leaveTypeId: number; days: number; note: string; expiresOn?: string }) => request<LeaveBalance[]>('/leave/adjust', { method: 'POST', silent: true, body: json(p) });
export const runAccrual = (asOf?: string) => request<{ asOf: string; leaveYear: string; credited: number; alreadyCredited: number }>('/leave/accrual', { method: 'POST', body: json({ asOf }), silent: true });
export const syncCompOff = () => request<{ granted: number }>('/leave/comp-off/sync', { method: 'POST', silent: true });

export const getLeaveConfig = () => request<{ types: LeaveType[]; settings: LeaveSettings }>('/leave-config');
export const createLeaveType = (p: LeaveTypePayload) => request<LeaveType>('/leave-config/types', { method: 'POST', silent: true, body: json(p) });
export const deleteLeaveType = (id: number) => request<null>(`/leave-config/types/${id}`, { method: 'DELETE', silent: true });
export const updateLeaveType = (id: number, p: LeaveTypePayload) => request<LeaveType>(`/leave-config/types/${id}`, { method: 'PUT', silent: true, body: json(p) });
export const saveLeaveSettings = (p: LeaveSettings) => {
  const { sandwichEnabled, sandwichWeeklyOffs, sandwichHolidays, sandwichRequireBothSides, leaveYearStartMonth, compOffEnabled, compOffCreditDays, compOffExpiryDays, compOffMinWorkedMinutes } = p;
  return request<LeaveSettings>('/leave-config/settings', {
    method: 'PUT',
    silent: true, // the page says "Settings saved"
    body: json({ sandwichEnabled, sandwichWeeklyOffs, sandwichHolidays, sandwichRequireBothSides, leaveYearStartMonth, compOffEnabled, compOffCreditDays, compOffExpiryDays, compOffMinWorkedMinutes }),
  });
};

export const REASON_TEXT: Record<CalcDay['reason'], string> = {
  LEAVE: 'Leave',
  HALF_DAY: 'Half day',
  OFF_NOT_COUNTED: 'Off day (not counted)',
  SANDWICH_WEEKLY_OFF: 'Weekly off counted (sandwich)',
  SANDWICH_HOLIDAY: 'Holiday counted (sandwich)',
};

/** Adds a supporting document to a leave that is waiting for a decision. PDF, JPG or PNG, up to 10 MB. Several may be added. */
export function uploadLeaveDocument(id: number, file: File) {
  const form = new FormData();
  form.append('file', file);
  return request<{ id: number; name: string }>(`/leave/applications/${id}/attachment`, { method: 'POST', body: form });
}

/** How a leave stage reads on screen. */
export const LEAVE_STATUS_LABEL: Record<LeaveApplication['status'], string> = {
  PENDING: 'Waiting for manager',
  MANAGER_APPROVED: 'Waiting for HR',
  APPROVED: 'Approved',
  REJECTED: 'Rejected',
  CANCELLED: 'Cancelled',
};

/** The documents of a leave: id and name. */
export function listLeaveDocuments(id: number) {
  return request<LeaveDocument[]>(`/leave/applications/${id}/attachments`);
}

/** Removes one document from a leave that is waiting for a decision. */
export function removeLeaveDocument(id: number, fileId: number) {
  return request<null>(`/leave/applications/${id}/attachments/${fileId}`, { method: 'DELETE' });
}

/** One document as an object URL, for the document viewer popup (needs the access token). */
export async function leaveDocumentUrl(id: number, fileId: number): Promise<string> {
  const token = getAccessToken();
  const res = await fetch(`${API_BASE_URL}/leave/applications/${id}/attachments/${fileId}`, { headers: token ? { Authorization: `Bearer ${token}` } : {}, cache: 'no-store' });
  if (!res.ok) throw new Error('Could not open the document');
  return URL.createObjectURL(await res.blob());
}

/** Days to at most 2 decimals (27.450000000000003 shows as 27.45). */
export const fmtDays = (n: number | null | undefined) => (n === null || n === undefined ? '' : String(Math.round((Number(n) + Number.EPSILON) * 100) / 100));
