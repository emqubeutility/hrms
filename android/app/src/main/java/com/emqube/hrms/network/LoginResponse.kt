package com.emqube.hrms.network

data class LoginApiResponse(
    val data: LoginData,
    val message: ApiMessage
)

data class LoginData(
    val accessToken: String,
    val refreshToken: String,
    val expiresIn: Int,
    val mustChangePassword: Boolean,
    val user: LoginUser
)

data class LoginUser(
    val id: Int,
    val username: String,
    val userTypeId: Int,
    val profileId: Int
)

data class ApiMessage(
    val code: String,
    val text: String
)