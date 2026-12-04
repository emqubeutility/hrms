package com.emqube.hrms

import android.os.Bundle
import android.widget.LinearLayout
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.ExceptionRowItem
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.network.SummaryRowItem
import com.emqube.hrms.network.ReportSummary
import kotlinx.coroutines.launch
import java.time.LocalDate

/**
 * Attendance reports for managers and HR (pages/attendance/reports.tsx).
 * Summary per employee, or one of the exception lists. CSV download is not on Android.
 */
class AttendanceReportsActivity : BaseScreenActivity() {

    private var from: LocalDate = LocalDate.now().withDayOfMonth(1)
    private var to: LocalDate = LocalDate.now().withDayOfMonth(LocalDate.now().lengthOfMonth())
    private var kind: String = "summary"

    private var summary: ReportSummary? = null
    private var exceptions: List<ExceptionRowItem> = emptyList()

    private lateinit var tabs: LinearLayout
    private lateinit var results: LinearLayout

    private val reports = listOf(
        "summary" to "Summary",
        "late" to "Late",
        "short" to "Short hours",
        "overtime" to "Overtime",
        "missing-punch" to "Missing punch",
        "absent" to "Absent",
        "pending" to "Pending approval",
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("Attendance reports")

        val filter = card()
        val dates = row()
        dates.addView(dateField(from) { from = it }.grow())
        dates.addView(txt("  to  ", 13f, "#64748B"))
        dates.addView(dateField(to) { to = it }.grow())
        filter.addView(dates)
        filter.addView(button("Show") { load() })
        add(filter)

        tabs = column()
        add(tabs)
        results = column()
        add(results)

        buildTabs()
        load()
    }

    private fun buildTabs() {
        tabs.removeAllViews()
        val scroll = android.widget.HorizontalScrollView(this)
        val line = row()
        reports.forEach { (key, label) ->
            line.addView(tab(label, key == kind) {
                kind = key
                buildTabs()
                load()
            })
        }
        scroll.addView(line)
        tabs.addView(scroll)
    }

    private fun load() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                if (kind == "summary") {
                    val response = RetrofitClient.apiService.getReportSummary(
                        "Bearer $token", from.toString(), to.toString()
                    )
                    if (!checkOk(response.code(), response.isSuccessful, "summary")) return@launch
                    summary = response.body()?.data
                    exceptions = emptyList()
                } else {
                    val response = RetrofitClient.apiService.getReportExceptions(
                        "Bearer $token", kind, from.toString(), to.toString()
                    )
                    if (!checkOk(response.code(), response.isSuccessful, kind)) return@launch
                    exceptions = response.body()?.data.orEmpty()
                    summary = null
                }
                hideError()
                render()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /** Returns false (after showing or handling the problem) when the call did not succeed. */
    private fun checkOk(code: Int, ok: Boolean, what: String): Boolean {
        if (code == 401) {
            sessionExpired()
            return false
        }
        if (!ok) {
            showError("Could not load the $what report: $code")
            return false
        }
        return true
    }

    private fun render() {
        results.removeAllViews()
        val current = summary
        if (kind == "summary") {
            if (current == null) return
            if (current.truncated == true) {
                results.addView(txt("The period has too many days to show in full. Use a shorter period.", 13f, "#92400E").apply {
                    setBackgroundColor(android.graphics.Color.parseColor("#FFFBEB"))
                    setPadding(dp(12), dp(10), dp(12), dp(10))
                })
            }
            val rows = current.rows.orEmpty()
            if (rows.isEmpty()) {
                results.addView(emptyState("No employees in this period."))
                return
            }
            rows.forEach { results.addView(summaryCard(it, current)) }
        } else {
            if (exceptions.isEmpty()) {
                results.addView(emptyState("Nothing to show for this report."))
                return
            }
            exceptions.forEach { results.addView(exceptionCard(it)) }
        }
    }

    private fun summaryCard(r: SummaryRowItem, report: ReportSummary): LinearLayout {
        val c = card()
        c.addView(txt(r.employeeName.orEmpty(), 14f, "#1E293B", bold = true))
        c.addView(txt(r.employeeCode.orEmpty(), 12f, "#64748B"))

        // Day counts by status, in the order the report defines them.
        val days = report.statuses.orEmpty().mapNotNull { s ->
            val n = s.code?.let { r.days?.get(it) }
            if (n == null || n == 0) null else s.name.orEmpty() to n
        }
        if (days.isNotEmpty()) {
            c.addView(txt(days.joinToString("   ·   ") { "${it.first} ${it.second}" }, 13f, "#334155").apply {
                setPadding(0, dp(4), 0, 0)
            })
        }
        c.addView(txt(
            "Late ${r.lateDays ?: 0} day(s), ${minutesText(r.lateMinutes)}   ·   Worked ${minutesText(r.workedMinutes)}   ·   Short ${minutesText(r.shortMinutes)}   ·   Overtime ${minutesText(r.overtimeMinutes)}",
            12f, "#475569"
        ).apply { setPadding(0, dp(4), 0, 0) })
        if ((r.pending ?: 0) > 0) {
            c.addView(txt("${r.pending} day(s) not approved yet", 12f, "#B45309"))
        }
        return c
    }

    private fun exceptionCard(r: ExceptionRowItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(r.employeeName.orEmpty(), 14f, "#1E293B", bold = true).grow())
        head.addView(pill(r.statusName ?: "—", parseColor(r.statusColor, "#64748B")))
        c.addView(head)
        c.addView(txt("${r.employeeCode.orEmpty()}  ·  ${formatDay(r.date)}", 12f, "#64748B"))
        c.addView(txt(
            "In ${clockOf(r.firstInAt)}   ·   Out ${clockOf(r.lastOutAt)}   ·   Worked ${minutesText(r.workedMinutes)}",
            13f, "#334155"
        ).apply { setPadding(0, dp(4), 0, 0) })
        val extra = mutableListOf<String>()
        if ((r.lateMinutes ?: 0) > 0) extra += "Late ${minutesText(r.lateMinutes)}"
        if ((r.shortMinutes ?: 0) > 0) extra += "Short ${minutesText(r.shortMinutes)}"
        if ((r.overtimeMinutes ?: 0) > 0) extra += "Overtime ${minutesText(r.overtimeMinutes)}"
        if (r.requiredMinutes != null) extra += "Required ${minutesText(r.requiredMinutes)}"
        if (extra.isNotEmpty()) c.addView(txt(extra.joinToString("   ·   "), 12f, "#475569"))
        if (r.approved == false) c.addView(txt("Not approved yet", 12f, "#B45309"))
        return c
    }
}
