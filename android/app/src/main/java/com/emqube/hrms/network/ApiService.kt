
package com.emqube.hrms.network

import okhttp3.ResponseBody
import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.POST
import retrofit2.http.PUT
import retrofit2.http.GET
import retrofit2.http.Header
import retrofit2.http.Path
import retrofit2.http.Query

interface ApiService {

    /** The signed-in account: name, role and linked employee. Same call the web app uses. */
    @GET("auth/me")
    suspend fun getMe(
        @Header("Authorization") token: String
    ): Response<CurrentUserApiResponse>

    /** Refresh token goes in X-Refresh-Token, matching the web client. */
    @POST("auth/logout")
    suspend fun logout(
        @Header("X-Refresh-Token") refreshToken: String
    ): Response<ResponseBody>

    /** Menu this user is granted; the same tree the web sidebar shows. */
    @GET("rbac/my-menu")
    suspend fun getMyMenu(
        @Header("Authorization") token: String
    ): Response<MenuApiResponse>

    @GET("attendance/today")
    suspend fun getTodayAttendance(
        @Header("Authorization") token: String
    ): Response<AttendanceApiResponse>

    @POST("attendance/mark")
    suspend fun markAttendance(
        @Header("Authorization") token: String,
        @Body request: MarkAttendanceRequest
    ): Response<AttendanceApiResponse>

    @POST("auth/login")
    suspend fun login(
        @Body request: LoginRequest
    ): Response<LoginApiResponse>

    /** The signed-in employee's own days in a date range (yyyy-MM-dd). */
    @GET("attendance/records/me")
    suspend fun getMyAttendance(
        @Header("Authorization") token: String,
        @Query("from") from: String,
        @Query("to") to: String
    ): Response<AttendanceRowsApiResponse>

    @GET("attendance/regularizations/me")
    suspend fun getMyCorrections(
        @Header("Authorization") token: String
    ): Response<RegularizationsApiResponse>

    @POST("attendance/regularizations")
    suspend fun requestCorrection(
        @Header("Authorization") token: String,
        @Body request: RegularizationRequest
    ): Response<RegularizationApiResponse>

    @PUT("attendance/regularizations/{id}/cancel")
    suspend fun cancelCorrection(
        @Header("Authorization") token: String,
        @Path("id") id: Int
    ): Response<ResponseBody>

    // ---- Team attendance, statuses, corrections, reports ----

    @GET("attendance/statuses")
    suspend fun getStatuses(
        @Header("Authorization") token: String
    ): Response<AttendanceStatusesApiResponse>

    @GET("attendance/records/team")
    suspend fun getTeamAttendance(
        @Header("Authorization") token: String,
        @Query("from") from: String,
        @Query("to") to: String
    ): Response<TeamAttendanceApiResponse>

    @PUT("attendance/records/{employeeId}/{date}")
    suspend fun editAttendance(
        @Header("Authorization") token: String,
        @Path("employeeId") employeeId: Int,
        @Path("date") date: String,
        @Body request: EditAttendanceRequest
    ): Response<EditAttendanceApiResponse>

    @GET("attendance/regularizations/team")
    suspend fun getTeamCorrections(
        @Header("Authorization") token: String,
        @Query("status") status: String?
    ): Response<RegularizationsApiResponse>

    @PUT("attendance/regularizations/{id}/decision")
    suspend fun decideCorrection(
        @Header("Authorization") token: String,
        @Path("id") id: Int,
        @Body request: DecisionRequest
    ): Response<ResponseBody>

    @GET("attendance/reports/summary")
    suspend fun getReportSummary(
        @Header("Authorization") token: String,
        @Query("from") from: String,
        @Query("to") to: String
    ): Response<ReportSummaryApiResponse>

    @GET("attendance/reports/exceptions")
    suspend fun getReportExceptions(
        @Header("Authorization") token: String,
        @Query("kind") kind: String,
        @Query("from") from: String,
        @Query("to") to: String
    ): Response<ExceptionRowsApiResponse>

    @GET("employees")
    suspend fun getEmployees(
        @Header("Authorization") token: String,
        @Query("search") search: String?,
        @Query("pageSize") pageSize: Int,
        @Query("isActive") isActive: Boolean
    ): Response<EmployeesApiResponse>

    // ---- Leave ----

    @GET("leave/types")
    suspend fun getMyLeaveTypes(
        @Header("Authorization") token: String,
        @Query("scope") scope: String = "mine"
    ): Response<LeaveTypesApiResponse>

    @GET("leave/balances")
    suspend fun getMyBalances(
        @Header("Authorization") token: String
    ): Response<LeaveBalancesApiResponse>

    @GET("leave/applications/me")
    suspend fun getMyLeave(
        @Header("Authorization") token: String
    ): Response<LeaveApplicationsApiResponse>

    @POST("leave/preview")
    suspend fun previewLeave(
        @Header("Authorization") token: String,
        @Body request: LeaveRequestBody
    ): Response<LeavePreviewApiResponse>

    @POST("leave/applications")
    suspend fun applyLeave(
        @Header("Authorization") token: String,
        @Body request: LeaveRequestBody
    ): Response<LeaveApplicationApiResponse>

    @PUT("leave/applications/{id}")
    suspend fun updateLeave(
        @Header("Authorization") token: String,
        @Path("id") id: Int,
        @Body request: LeaveRequestBody
    ): Response<LeaveApplicationApiResponse>

    @PUT("leave/applications/{id}/cancel")
    suspend fun cancelLeave(
        @Header("Authorization") token: String,
        @Path("id") id: Int
    ): Response<ResponseBody>

    @GET("leave/applications/team")
    suspend fun getTeamLeave(
        @Header("Authorization") token: String,
        @Query("status") status: String?
    ): Response<LeaveApplicationsApiResponse>

    @PUT("leave/applications/{id}/decision")
    suspend fun decideLeave(
        @Header("Authorization") token: String,
        @Path("id") id: Int,
        @Body request: DecisionRequest
    ): Response<ResponseBody>

    @GET("leave/calendar")
    suspend fun getLeaveCalendar(
        @Header("Authorization") token: String,
        @Query("from") from: String,
        @Query("to") to: String,
        @Query("scope") scope: String
    ): Response<LeaveApplicationsApiResponse>

    @GET("leave/comp-off")
    suspend fun getCompOff(
        @Header("Authorization") token: String,
        @Query("scope") scope: String
    ): Response<CompOffApiResponse>
}
