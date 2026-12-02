
package com.emqube.hrms.network

data class AttendanceApiResponse(
    val data: TodayAttendance,
    val message: ApiMessage
)

data class TodayAttendance(
    val date: String,
    val timeZone: String,
    val localTime: String,
    val next: String,
    val canMark: Boolean,
    val blockedReason: String?,
    val settings: AttendanceSettings,
    val record: AttendanceRecord?,
    val punches: List<AttendancePunch>
)

data class AttendanceSettings(
    val moodEnabled: Boolean,
    val gpsRequirement: String,
    val addressRequirement: String,
    val moods: List<String>
)

data class AttendanceRecord(
    val id: String,
    val employeeId: Int,
    val date: String,
    val statusCode: String,
    val statusName: String,
    val statusColor: String,
    val isPresent: Boolean,
    val firstInAt: String?,
    val lastOutAt: String?,
    val lateMinutes: Int,
    val workedMinutes: Int?,
    val approved: Boolean,
    val source: String,
    val remarks: String?
)

data class AttendancePunch(
    val type: String,
    val at: String,
    val source: String
)

data class MarkAttendanceRequest(
    val coordinates: String? = null,
    val address: String? = null,
    val mood: String? = null,
    val date: String? = null
)
