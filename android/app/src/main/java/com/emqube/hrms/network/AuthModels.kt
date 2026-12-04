package com.emqube.hrms.network

data class CurrentUserApiResponse(
    val data: CurrentUser?,
    val message: ApiMessage?
)

data class CurrentUser(
    val id: Int?,
    val username: String?,
    val userTypeId: Int?,
    val profileId: Int?,
    val mustChangePassword: Boolean?,
    val userType: UserTypeRef?,
    val profile: ProfileRef?
)

data class UserTypeRef(
    val name: String?
)

data class ProfileRef(
    val name: String?,
    val lastName: String?,
    val email: String?,
    val employee: EmployeeRef?
)

data class EmployeeRef(
    val id: Int?
)
