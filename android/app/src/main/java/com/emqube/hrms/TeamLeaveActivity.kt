package com.emqube.hrms

import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.DecisionRequest
import com.emqube.hrms.network.LeaveApplicationItem
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch
import java.time.LocalDate

/**
 * The team's leave (pages/leave/team.tsx): what is waiting for a decision, who is off,
 * and the team's comp off. Approve or reject from the waiting list.
 */
class TeamLeaveActivity : BaseScreenActivity() {

    private enum class Tab { WAITING, WHO_IS_OFF, COMP_OFF }

    private var activeTab = Tab.WAITING
    private var waitingCount = 0

    private lateinit var tabBar: LinearLayout
    private lateinit var results: LinearLayout

    // Tab containers (each is a LinearLayout with the label TextView + a bottom indicator View)
    private lateinit var tvTabWaiting: TextView
    private lateinit var tvTabWhoIsOff: TextView
    private lateinit var tvTabCompOff: TextView
    private lateinit var indWaiting: View
    private lateinit var indWhoIsOff: View
    private lateinit var indCompOff: View

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("Team leave")

        // Subtitle
        add(txt(
            "Approving takes the days from the balance and marks the days on attendance. The days are counted again when you approve.",
            14f, "#64748B"
        ).apply { setPadding(0, dp(4), 0, dp(16)) })

        // Tab bar — all three tabs share width equally
        tabBar = buildTabBar()
        add(tabBar)

        // Thin full-width divider under tabs
        add(View(this).apply {
            setBackgroundColor(Color.parseColor("#E2E8F0"))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
                .apply { bottomMargin = dp(16) }
        })

        results = column()
        add(results)

        loadWaiting()
    }

    /* ------------------------------------------------------------ tab bar */

    private fun buildTabBar(): LinearLayout {
        val bar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            weightSum = 3f
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }

        val (c1, tv1, ind1) = tabItem("Waiting for approval (0)", Tab.WAITING)
        val (c2, tv2, ind2) = tabItem("Who is off", Tab.WHO_IS_OFF)
        val (c3, tv3, ind3) = tabItem("Comp off", Tab.COMP_OFF)

        tvTabWaiting = tv1; indWaiting = ind1
        tvTabWhoIsOff = tv2; indWhoIsOff = ind2
        tvTabCompOff = tv3; indCompOff = ind3

        bar.addView(c1)
        bar.addView(c2)
        bar.addView(c3)
        return bar
    }

    /** Returns Triple(container, label TextView, bottom indicator View) */
    private fun tabItem(label: String, tab: Tab): Triple<LinearLayout, TextView, View> {
        val tv = TextView(this).apply {
            text = label
            textSize = 12f
            gravity = Gravity.CENTER
            isSingleLine = false
            setPadding(dp(4), dp(8), dp(4), dp(6))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }
        val indicator = View(this).apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(2))
        }
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            setOnClickListener { switchTab(tab) }
            addView(tv)
            addView(indicator)
        }
        styleTab(tv, indicator, tab == activeTab)
        return Triple(container, tv, indicator)
    }

    private fun styleTab(tv: TextView, indicator: View, selected: Boolean) {
        if (selected) {
            tv.setTextColor(Color.parseColor("#2563EB"))
            tv.setTypeface(null, android.graphics.Typeface.BOLD)
            indicator.setBackgroundColor(Color.parseColor("#2563EB"))
        } else {
            tv.setTextColor(Color.parseColor("#64748B"))
            tv.setTypeface(null, android.graphics.Typeface.NORMAL)
            indicator.setBackgroundColor(Color.TRANSPARENT)
        }
    }

    private fun switchTab(tab: Tab) {
        activeTab = tab
        styleTab(tvTabWaiting, indWaiting, tab == Tab.WAITING)
        styleTab(tvTabWhoIsOff, indWhoIsOff, tab == Tab.WHO_IS_OFF)
        styleTab(tvTabCompOff, indCompOff, tab == Tab.COMP_OFF)
        load()
    }

    /* ------------------------------------------------------------ loading */

    private fun load() {
        results.removeAllViews()
        when (activeTab) {
            Tab.WAITING -> loadWaiting()
            Tab.WHO_IS_OFF -> loadWhoIsOff()
            Tab.COMP_OFF -> loadCompOff()
        }
    }

    private fun loadWaiting() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getTeamLeave("Bearer $token", null)
                if (!checkOk(response.code(), response.isSuccessful)) return@launch
                hideError()
                val waiting = response.body()?.data.orEmpty()
                    .filter { it.status == "PENDING" || it.status == "MANAGER_APPROVED" }
                waitingCount = waiting.size
                tvTabWaiting.text = "Waiting for approval ($waitingCount)"
                styleTab(tvTabWaiting, indWaiting, activeTab == Tab.WAITING)
                if (waiting.isEmpty()) {
                    results.addView(emptyCard("Nothing is waiting for you."))
                    return@launch
                }
                waiting.forEach { results.addView(waitingCard(it)) }
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun loadWhoIsOff() {
        val token = accessToken() ?: return
        val from = LocalDate.now()
        val to = from.plusDays(30)
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getLeaveCalendar(
                    "Bearer $token", from.toString(), to.toString(), "team"
                )
                if (!checkOk(response.code(), response.isSuccessful)) return@launch
                hideError()
                val off = response.body()?.data.orEmpty()
                    .sortedWith(compareBy<LeaveApplicationItem>({ it.fromDate }, { it.employeeName }))
                if (off.isEmpty()) {
                    results.addView(emptyCard("Nobody on the team is off in the next 30 days."))
                    return@launch
                }
                off.forEach { results.addView(offCard(it)) }
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun loadCompOff() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getCompOff("Bearer $token", "team")
                if (!checkOk(response.code(), response.isSuccessful)) return@launch
                hideError()
                val rows = response.body()?.data.orEmpty()
                if (rows.isEmpty()) {
                    results.addView(emptyCard("No comp off records for the team."))
                    return@launch
                }
                compOffSection(rows, team = true, target = results)
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ cards */

    private fun emptyCard(message: String): LinearLayout {
        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(24), dp(40), dp(24), dp(40))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }
        val icon = ImageView(this).apply {
            setImageResource(R.drawable.ic_calendar_check)
            layoutParams = LinearLayout.LayoutParams(dp(80), dp(80)).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                bottomMargin = dp(16)
            }
        }
        card.addView(icon)
        card.addView(txt(message, 16f, "#1E293B", bold = true).apply {
            gravity = Gravity.CENTER
            textAlignment = TextView.TEXT_ALIGNMENT_CENTER
        })
        return card
    }

    private fun waitingCard(a: LeaveApplicationItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(a.employeeName.orEmpty(), 14f, "#1E293B", bold = true).grow())
        head.addView(statusBadge(a.status))
        c.addView(head)
        c.addView(txt("${a.employeeCode.orEmpty()}  ·  ${a.leaveType?.name.orEmpty()}", 12f, "#64748B")
            .apply { setPadding(0, dp(2), 0, 0) })
        c.addView(txt(rangeText(a), 13f, "#334155").apply { setPadding(0, dp(4), 0, 0) })
        c.addView(txt(
            "${fmt(a.totalDays)} day(s)" + if (!a.variant.isNullOrBlank()) "  ·  ${a.variant}" else "",
            12f, "#475569"
        ))
        if (!a.reason.isNullOrBlank()) {
            c.addView(txt("\"${a.reason}\"", 12f, "#64748B").apply { setPadding(0, dp(2), 0, 0) })
        }

        val actions = row().apply { setPadding(0, dp(8), 0, 0) }
        actions.addView(actionBtn("Approve", "#16A34A", "#F0FDF4") { decide(a, true) })
        actions.addView(actionBtn("Reject", "#DC2626", "#FEF2F2") { decide(a, false) })
        c.addView(actions)
        return c
    }

    private fun offCard(a: LeaveApplicationItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(a.employeeName.orEmpty(), 14f, "#1E293B", bold = true).grow())
        head.addView(txt(a.leaveType?.name.orEmpty(), 12f, "#64748B"))
        c.addView(head)
        c.addView(txt(rangeText(a), 13f, "#334155").apply { setPadding(0, dp(4), 0, 0) })
        if (!a.employeeCode.isNullOrBlank()) {
            c.addView(txt(a.employeeCode, 12f, "#94A3B8"))
        }
        return c
    }

    private fun statusBadge(status: String?): TextView {
        val (label, bg, fg) = when (status) {
            "PENDING"          -> Triple("Pending",          "#FEF3C7", "#B45309")
            "MANAGER_APPROVED" -> Triple("Manager approved", "#DBEAFE", "#1D4ED8")
            "APPROVED"         -> Triple("Approved",         "#DCFCE7", "#16A34A")
            "REJECTED"         -> Triple("Rejected",         "#FEE2E2", "#DC2626")
            else               -> Triple(status.orEmpty(),   "#F1F5F9", "#64748B")
        }
        return TextView(this).apply {
            text = label
            textSize = 11f
            setTypeface(null, android.graphics.Typeface.BOLD)
            setTextColor(Color.parseColor(fg))
            setPadding(dp(10), dp(3), dp(10), dp(3))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(20).toFloat()
                setColor(Color.parseColor(bg))
            }
        }
    }

    private fun actionBtn(label: String, fgHex: String, bgHex: String, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 13f
            setTypeface(null, android.graphics.Typeface.BOLD)
            setTextColor(Color.parseColor(fgHex))
            gravity = Gravity.CENTER
            setPadding(dp(20), dp(8), dp(20), dp(8))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                setColor(Color.parseColor(bgHex))
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { marginEnd = dp(8) }
            setOnClickListener { onClick() }
        }

    /* ------------------------------------------------------------ decide */

    private fun decide(a: LeaveApplicationItem, approve: Boolean) {
        val note = input(if (approve) "Note (optional)" else "Reason for rejecting")
        val body = column().apply {
            addView(txt(
                "${a.employeeName.orEmpty()} · ${a.leaveType?.name.orEmpty()} · ${rangeText(a)}",
                14f, "#1E293B", bold = true
            ))
            addView(note)
        }
        formDialog(if (approve) "Approve leave" else "Reject leave", if (approve) "Approve" else "Reject", body) {
            if (!approve && note.text.toString().trim().isEmpty()) {
                toast("Please give a reason for rejecting")
                return@formDialog false
            }
            send(a.id, approve, note.text.toString().trim().takeIf { it.isNotEmpty() })
            true
        }
    }

    private fun send(id: Int, approve: Boolean, note: String?) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = withLoader("Saving decision…") {
                    RetrofitClient.apiService.decideLeave(
                        "Bearer $token", id, DecisionRequest(approve, note)
                    )
                }
                if (response.code() == 401) { sessionExpired(); return@launch }
                if (!response.isSuccessful) { showError(apiError(response)); return@launch }
                hideError()
                toast(if (approve) "Approved" else "Rejected")
                load()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ helpers */

    private fun checkOk(code: Int, ok: Boolean): Boolean {
        if (code == 401) { sessionExpired(); return false }
        if (!ok) { showError("Could not load team leave: $code"); return false }
        return true
    }

    private fun rangeText(a: LeaveApplicationItem): String = when {
        a.toDate != null && a.toDate != a.fromDate -> "${formatDay(a.fromDate)} to ${formatDay(a.toDate)}"
        !a.halfDayPart.isNullOrBlank() -> "${formatDay(a.fromDate)} (${a.halfDayPart.lowercase()} half)"
        else -> formatDay(a.fromDate)
    }
}
