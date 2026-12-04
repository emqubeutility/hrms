package com.emqube.hrms.network

// ---- Attendance: team, statuses, edit, corrections, reports ----

data class AttendanceStatusesApiResponse(val data: List<AttendanceStatusItem>?, val message: ApiMessage?)

data class AttendanceStatusItem(
    val code: String?,
    val name: String?,
    val color: String?,
    val isActive: Boolean?
)

data class TeamAttendanceApiResponse(val data: List<TeamAttendanceRow>?, val message: ApiMessage?)

/** One employee-day on the team view (GET /attendance/records/team). */
data class TeamAttendanceRow(
    val id: String?,
    val employeeId: Int,
    val employeeCode: String?,
    val employeeName: String?,
    val date: String?,
    val statusCode: String?,
    val statusName: String?,
    val statusColor: String?,
    val approved: Boolean?,
    val lateMinutes: Int?,
    val workedMinutes: Int?,
    val inLocal: String?,
    val outLocal: String?,
    val hasCompOff: Boolean?
)

/** Body for PUT /attendance/records/{employeeId}/{date}. Null fields are left out of the JSON. */
data class EditAttendanceRequest(
    val inTime: String? = null,
    val outTime: String? = null,
    val statusCode: String? = null,
    val remarks: String? = null,
    val compOffEligible: Boolean? = null
)

data class EditAttendanceApiResponse(val data: EditAttendanceResult?, val message: ApiMessage?)

data class EditAttendanceResult(val compOffGranted: Boolean?, val compOffRemoved: Boolean?)

data class DecisionRequest(val approve: Boolean, val note: String?)

data class ReportSummaryApiResponse(val data: ReportSummary?, val message: ApiMessage?)

data class ReportSummary(
    val statuses: List<ReportStatus>?,
    val rows: List<SummaryRowItem>?,
    val truncated: Boolean?
)

data class ReportStatus(val code: String?, val name: String?, val color: String?)

data class SummaryRowItem(
    val employeeId: Int,
    val employeeCode: String?,
    val employeeName: String?,
    val days: Map<String, Int>?,
    val lateDays: Int?,
    val lateMinutes: Int?,
    val workedMinutes: Int?,
    val shortMinutes: Int?,
    val overtimeMinutes: Int?,
    val pending: Int?
)

data class ExceptionRowsApiResponse(val data: List<ExceptionRowItem>?, val message: ApiMessage?)

data class ExceptionRowItem(
    val date: String?,
    val employeeId: Int,
    val employeeCode: String?,
    val employeeName: String?,
    val statusName: String?,
    val statusColor: String?,
    val firstInAt: String?,
    val lastOutAt: String?,
    val lateMinutes: Int?,
    val workedMinutes: Int?,
    val requiredMinutes: Int?,
    val shortMinutes: Int?,
    val overtimeMinutes: Int?,
    val approved: Boolean?
)

// ---- Employees (for HR "add a day") ----

data class EmployeesApiResponse(val data: List<EmployeeItem>?, val message: ApiMessage?)

data class EmployeeItem(
    val id: Int,
    val employeeCode: String?,
    val profile: EmployeeProfile?
)

data class EmployeeProfile(val name: String?, val lastName: String?)

// ---- Leave ----

data class LeaveTypesApiResponse(val data: List<LeaveTypeItem>?, val message: ApiMessage?)

data class LeaveTypeItem(
    val id: Int,
    val code: String?,
    val name: String?,
    val balanceTracking: Boolean?,
    val requiresDocument: Boolean?,
    val documentAfterDays: Int?,
    val allowHalfDay: Boolean?,
    val variants: List<LeaveVariant>?,
    val variantLabel: String?,
    val eventWindowMonths: Int?,
    val eventLabel: String?,
    val isCompOff: Boolean?
)

data class LeaveVariant(val label: String?, val maxDays: Int?)

data class LeaveBalancesApiResponse(val data: List<LeaveBalanceItem>?, val message: ApiMessage?)

data class LeaveBalanceItem(
    val leaveTypeId: Int,
    val name: String?,
    val balanceTracking: Boolean?,
    val balance: Double?,
    val pending: Double?,
    val available: Double?,
    val nextExpiry: String?
)

data class LeaveApplicationsApiResponse(val data: List<LeaveApplicationItem>?, val message: ApiMessage?)

data class LeaveApplicationApiResponse(val data: LeaveApplicationItem?, val message: ApiMessage?)

data class LeaveApplicationItem(
    val id: Int,
    val employeeId: Int?,
    val employeeCode: String?,
    val employeeName: String?,
    val leaveType: LeaveTypeRef?,
    val fromDate: String?,
    val toDate: String?,
    val halfDayPart: String?,
    val requestedDays: Double?,
    val sandwichDays: Double?,
    val totalDays: Double?,
    val status: String?,
    val reason: String?,
    val decisionNote: String?,
    val createdAt: String?,
    val calculation: List<CalcDayItem>?,
    val variant: String?
)

data class LeaveTypeRef(val id: Int, val name: String?, val isPaid: Boolean?)

data class CalcDayItem(val date: String?, val kind: String?, val days: Double?, val reason: String?)

data class LeavePreviewApiResponse(val data: LeavePreviewItem?, val message: ApiMessage?)

data class LeavePreviewItem(
    val requestedDays: Double?,
    val sandwichDays: Double?,
    val totalDays: Double?,
    val days: List<CalcDayItem>?,
    val available: Double?,
    val enough: Boolean?,
    val warnings: List<String>?,
    val requiresApproval: Boolean?
)

/** Body for leave preview / apply / edit. Null fields are left out of the JSON. */
data class LeaveRequestBody(
    val leaveTypeId: Int,
    val fromDate: String,
    val toDate: String,
    val halfDayPart: String? = null,
    val eventDate: String? = null,
    val variant: String? = null,
    val reason: String? = null
)

data class CompOffApiResponse(val data: List<CompOffItem>?, val message: ApiMessage?)

data class CompOffItem(
    val id: Int,
    val employeeName: String?,
    val employeeCode: String?,
    val leaveType: String?,
    val workedOn: String?,
    val creditedOn: String?,
    val expiresOn: String?,
    val daysLeft: Int?,
    val quantity: Double?,
    val used: Double?,
    val remaining: Double?,
    val lost: Double?,
    val state: String?
)
