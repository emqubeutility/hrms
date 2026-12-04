package com.emqube.hrms

import android.graphics.Color
import android.os.Bundle
import android.widget.LinearLayout
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.CompOffItem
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

    private enum class View { WAITING, WHO_IS_OFF, COMP_OFF }

    private var view = View.WAITING
    private lateinit var tabs: LinearLayout
    private lateinit var results: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("Team leave")

        tabs = column()
        add(tabs)
        results = column()
        add(results)

        buildTabs()
        load()
    }

    private fun buildTabs() {
        tabs.removeAllViews()
        val line = row()
        line.addView(tab("Waiting for approval", view == View.WAITING) { switch(View.WAITING) })
        line.addView(tab("Who is off", view == View.WHO_IS_OFF) { switch(View.WHO_IS_OFF) })
        line.addView(tab("Comp off", view == View.COMP_OFF) { switch(View.COMP_OFF) })
        tabs.addView(line)
    }

    private fun switch(next: View) {
        view = next
        buildTabs()
        load()
    }

    private fun load() {
        results.removeAllViews()
        when (view) {
            View.WAITING -> loadWaiting()
            View.WHO_IS_OFF -> loadWhoIsOff()
            View.COMP_OFF -> loadCompOff()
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
                if (waiting.isEmpty()) {
                    results.addView(emptyState("Nothing waiting for a decision."))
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
                    results.addView(emptyState("Nobody on the team is off in the next 30 days."))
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
                compOffSection(response.body()?.data.orEmpty(), team = true, target = results)
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /** Handles 401 and non-success responses. Returns true when the body can be used. */
    private fun checkOk(code: Int, ok: Boolean): Boolean {
        if (code == 401) {
            sessionExpired()
            return false
        }
        if (!ok) {
            showError("Could not load team leave: $code")
            return false
        }
        return true
    }

    private fun waitingCard(a: LeaveApplicationItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(a.employeeName.orEmpty(), 14f, "#1E293B", bold = true).grow())
        head.addView(pill(statusLabel(a.status), statusColor(a.status)))
        c.addView(head)
        c.addView(txt("${a.employeeCode.orEmpty()}  ·  ${a.leaveType?.name.orEmpty()}", 12f, "#64748B"))
        c.addView(txt(rangeText(a), 13f, "#334155").apply { setPadding(0, dp(4), 0, 0) })
        c.addView(txt("${fmt(a.totalDays)} day(s)" + if (!a.variant.isNullOrBlank()) "  ·  ${a.variant}" else "", 12f, "#475569"))
        if (!a.reason.isNullOrBlank()) c.addView(txt("Reason: ${a.reason}", 12f, "#64748B"))

        val actions = row()
        actions.addView(button("Approve", "#16A34A") { decide(a, true) })
        actions.addView(button("Reject", "#DC2626", filled = false) { decide(a, false) })
        c.addView(actions)
        return c
    }

    private fun offCard(a: LeaveApplicationItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(a.employeeName.orEmpty(), 14f, "#1E293B", bold = true).grow())
        head.addView(txt(a.leaveType?.name.orEmpty(), 12f, "#64748B"))
        c.addView(head)
        c.addView(txt(rangeText(a), 13f, "#334155"))
        return c
    }

    private fun rangeText(a: LeaveApplicationItem): String = when {
        a.toDate != null && a.toDate != a.fromDate -> "${formatDay(a.fromDate)} to ${formatDay(a.toDate)}"
        !a.halfDayPart.isNullOrBlank() -> "${formatDay(a.fromDate)} (${a.halfDayPart.lowercase()} half)"
        else -> formatDay(a.fromDate)
    }

    private fun statusLabel(status: String?): String = when (status) {
        "PENDING" -> "Waiting for approval"
        "MANAGER_APPROVED" -> "Manager approved"
        "APPROVED" -> "Approved"
        "REJECTED" -> "Rejected"
        "CANCELLED" -> "Cancelled"
        else -> status.orEmpty()
    }

    private fun statusColor(status: String?): Int = when (status) {
        "PENDING" -> Color.parseColor("#B45309")
        "MANAGER_APPROVED" -> Color.parseColor("#2563EB")
        "APPROVED" -> Color.parseColor("#16A34A")
        "REJECTED" -> Color.parseColor("#DC2626")
        else -> Color.parseColor("#64748B")
    }

    private fun decide(a: LeaveApplicationItem, approve: Boolean) {
        val note = input(if (approve) "Note (optional)" else "Reason for rejecting")
        val body = column().apply {
            addView(txt("${a.employeeName.orEmpty()} · ${a.leaveType?.name.orEmpty()} · ${rangeText(a)}", 14f, "#1E293B", bold = true))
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
                val response = RetrofitClient.apiService.decideLeave("Bearer $token", id, DecisionRequest(approve, note))
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError(apiError(response))
                    return@launch
                }
                hideError()
                toast(if (approve) "Approved" else "Rejected")
                load()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }
}
