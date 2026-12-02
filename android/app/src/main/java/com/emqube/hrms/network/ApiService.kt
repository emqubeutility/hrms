
package com.emqube.hrms.network

import retrofit2.Response
import retrofit2.http.Body
import retrofit2.http.POST
import retrofit2.http.GET
import retrofit2.http.Header

interface ApiService {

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
}
