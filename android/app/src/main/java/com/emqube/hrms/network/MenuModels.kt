package com.emqube.hrms.network

data class MenuApiResponse(
    val data: List<MenuNode>?,
    val message: ApiMessage?
)

/** One entry of the menu this user is granted (GET /rbac/my-menu). A node with a pageUrl is a link; otherwise it is a group heading. */
data class MenuNode(
    val id: Int,
    val name: String?,
    val pageUrl: String?,
    val displayOrder: Int?,
    val isActive: Boolean?,
    val children: List<MenuNode>?
)
