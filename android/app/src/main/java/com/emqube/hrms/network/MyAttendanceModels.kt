package com.emqube.hrms.network

data class AttendanceRowsApiResponse(
    val data: List<AttendanceRowItem>?,
    val message: ApiMessage?
)

/** One day of the signed-in employee's attendance (GET /attendance/records/me). */
data class AttendanceRowItem(
    val id: String?,
    val date: String?,
    val statusCode: String?,
    val statusName: String?,
    val statusColor: String?,
    val approved: Boolean?,
    val firstInAt: String?,
    val lastOutAt: String?,
    val lateMinutes: Int?,
    val workedMinutes: Int?,
    val remarks: String?,
    val timeZone: String?,
    val inLocal: String?,
    val outLocal: String?
)

data class RegularizationsApiResponse(
    val data: List<RegularizationItem>?,
    val message: ApiMessage?
)

data class RegularizationApiResponse(
    val data: RegularizationItem?,
    val message: ApiMessage?
)

/** A correction request the employee has sent (GET /attendance/regularizations/me). */
data class RegularizationItem(
    val id: Int,
    val employeeName: String? = null,
    val employeeCode: String? = null,
    val date: String?,
    val requestedIn: String?,
    val requestedOut: String?,
    val reason: String?,
    val status: String?,
    val decisionNote: String?
)

/** Body for POST /attendance/regularizations. Null times are left out of the JSON. */
data class RegularizationRequest(
    val date: String,
    val inTime: String?,
    val outTime: String?,
    val reason: String
)
