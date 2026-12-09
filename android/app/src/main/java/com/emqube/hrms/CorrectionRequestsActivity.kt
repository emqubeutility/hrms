package com.emqube.hrms

import android.graphics.Color
import android.os.Bundle
import android.view.ViewGroup
import android.widget.HorizontalScrollView
import android.widget.LinearLayout
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.DecisionRequest
import com.emqube.hrms.network.RegularizationItem
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch

/**
 * Team correction requests with approve / reject (pages/attendance/corrections.tsx).
 */
class CorrectionRequestsActivity : BaseScreenActivity() {

    /** null means all statuses. */
    private var filter: String? = "PENDING"
    private var items: List<RegularizationItem> = emptyList()

    private lateinit var tabs: LinearLayout
    private lateinit var results: LinearLayout

    private val filters = listOf(
        "PENDING" to "Pending",
        "APPROVED" to "Approved",
        "REJECTED" to "Rejected",
        "CANCELLED" to "Cancelled",
        "ALL" to "All",
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("Correction requests")

        tabs = column()
        add(tabs)
        results = column()
        add(results)

        buildTabs()
        load()
    }

    private fun buildTabs() {
        tabs.removeAllViews()
        val line = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }
        filters.forEach { (key, label) ->
            val selected = (key == "ALL" && filter == null) || key == filter
            line.addView(tab(label, selected) {
                filter = if (key == "ALL") null else key
                buildTabs()
                load()
            })
        }
        val scroll = HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = false
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            addView(line)
        }
        tabs.addView(scroll)
    }

    private fun load() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getTeamCorrections("Bearer $token", filter)
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError("Could not load correction requests: ${response.code()}")
                    return@launch
                }
                hideError()
                items = response.body()?.data.orEmpty()
                render()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun render() {
        results.removeAllViews()
        if (items.isEmpty()) {
            results.addView(emptyState("No correction requests here."))
            return
        }
        items.forEach { results.addView(itemCard(it)) }
    }

    private fun itemCard(item: RegularizationItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(item.employeeName.orEmpty().ifEmpty { "Employee" }, 14f, "#1E293B", bold = true).grow())
        val status = item.status.orEmpty()
        head.addView(pill(status.ifEmpty { "—" }, statusColor(status)))
        c.addView(head)

        val code = item.employeeCode.orEmpty()
        c.addView(txt(listOf(code, formatDay(item.date)).filter { it.isNotEmpty() }.joinToString("  ·  "), 12f, "#64748B"))
        c.addView(txt(
            "Requested in ${clockOrDash(item.requestedIn)}   ·   out ${clockOrDash(item.requestedOut)}",
            13f, "#334155"
        ).apply { setPadding(0, dp(4), 0, 0) })
        if (!item.reason.isNullOrBlank()) {
            c.addView(txt("Reason: ${item.reason}", 13f, "#334155").apply {
                setPadding(0, 0, 0, dp(12))
            })
        }
        if (!item.decisionNote.isNullOrBlank()) {
            c.addView(txt("Note: ${item.decisionNote}", 12f, "#64748B"))
        }

        if (status == "PENDING") {
            val actions = row().apply { setPadding(0, dp(8), 0, 0) }
            actions.addView(button("Approve", "#16A34A") { decide(item, true) })
            actions.addView(button("Reject", "#DC2626", filled = false) { decide(item, false) })
            c.addView(actions)
        }
        return c
    }

    private fun statusColor(status: String): Int = when (status) {
        "PENDING" -> Color.parseColor("#D97706")
        "APPROVED" -> Color.parseColor("#16A34A")
        "REJECTED" -> Color.parseColor("#DC2626")
        else -> Color.parseColor("#64748B")
    }

    /** Local time as HH:mm, or a dash when the request left it out. */
    private fun clockOrDash(v: String?): String {
        if (v.isNullOrBlank()) return "—"
        if (v.length >= 5 && v[2] == ':') return v.take(5)
        return clockOf(v)
    }

    private fun decide(item: RegularizationItem, approve: Boolean) {
        val note = input(if (approve) "Note (optional)" else "Reason for rejecting")
        formDialog(if (approve) "Approve correction" else "Reject correction", if (approve) "Approve" else "Reject", column().apply {
            addView(txt("${item.employeeName.orEmpty()} · ${formatDay(item.date)}", 14f, "#1E293B", bold = true))
            addView(note)
        }) {
            if (!approve && note.text.toString().trim().isEmpty()) {
                toast("Please give a reason for rejecting")
                return@formDialog false
            }
            send(item.id, approve, note.text.toString().trim().takeIf { it.isNotEmpty() })
            true
        }
    }

    private fun send(id: Int, approve: Boolean, note: String?) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = withLoader("Saving decision…") {
                    RetrofitClient.apiService.decideCorrection(
                        "Bearer $token", id, DecisionRequest(approve, note)
                    )
                }
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError("Could not save the decision: ${response.code()}")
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
