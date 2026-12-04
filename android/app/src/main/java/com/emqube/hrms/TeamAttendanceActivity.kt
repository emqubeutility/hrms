package com.emqube.hrms

import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.view.Gravity
import android.view.ViewGroup
import android.widget.HorizontalScrollView
import android.widget.LinearLayout
import android.widget.TableLayout
import android.widget.TableRow
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.AttendanceStatusItem
import com.emqube.hrms.network.EditAttendanceRequest
import com.emqube.hrms.network.EmployeeItem
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.network.TeamAttendanceRow
import kotlinx.coroutines.launch
import java.time.LocalDate
import java.time.YearMonth
import java.time.format.DateTimeFormatter
import java.util.Locale

/**
 * Team attendance for one month, with the same filters and actions as pages/attendance/team.tsx.
 * Approve or edit a day from its row. HR can also add or correct any day.
 */
class TeamAttendanceActivity : BaseScreenActivity() {

    private var month: YearMonth = YearMonth.now()
    private var pendingOnly = false
    private val empFilter = mutableSetOf<String>()
    private val statusFilter = mutableSetOf<String>()
    private var dayFrom: LocalDate? = null
    private var dayTo: LocalDate? = null
    private var onlyLate = false
    private var onlyMissingOut = false
    private var onlyCompOff = false

    private var isHr = false
    private var statuses: List<AttendanceStatusItem> = emptyList()
    private var rows: List<TeamAttendanceRow> = emptyList()

    private lateinit var controls: LinearLayout
    private lateinit var results: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("Team attendance")

        controls = column()
        add(controls)
        results = column()
        add(results)

        loadStatuses()
        checkHr { hr ->
            isHr = hr
            renderControls()
            renderTable()
        }
        renderControls()
        load()
    }

    /* ------------------------------------------------------------ data */

    private fun loadStatuses() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getStatuses("Bearer $token")
                statuses = response.body()?.data.orEmpty().filter { it.isActive != false }
                renderControls()
            } catch (e: Exception) {
                // Status choices stay empty; the edit dialog will say so.
            }
        }
    }

    private fun load() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getTeamAttendance(
                    "Bearer $token", month.atDay(1).toString(), month.atEndOfMonth().toString()
                )
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError(apiError(response))
                    return@launch
                }
                hideError()
                rows = response.body()?.data.orEmpty()
                renderControls()
                renderTable()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ filters */

    private fun visibleRows(): List<TeamAttendanceRow> {
        val from = dayFrom
        val to = dayTo
        return rows.filter { r ->
            val day = parseDate(r.date)
            (!pendingOnly || r.approved == false) &&
                (empFilter.isEmpty() || empFilter.contains(r.employeeId.toString())) &&
                (statusFilter.isEmpty() || statusFilter.contains(r.statusCode.orEmpty())) &&
                (from == null || (day != null && !day.isBefore(from))) &&
                (to == null || (day != null && !day.isAfter(to))) &&
                (!onlyLate || (r.lateMinutes ?: 0) > 0) &&
                (!onlyMissingOut || (!r.inLocal.isNullOrBlank() && r.outLocal.isNullOrBlank())) &&
                (!onlyCompOff || r.hasCompOff == true)
        }
    }

    private fun filtersOn(): Boolean =
        pendingOnly || empFilter.isNotEmpty() || statusFilter.isNotEmpty() ||
            dayFrom != null || dayTo != null || onlyLate || onlyMissingOut || onlyCompOff

    private fun clearFilters() {
        pendingOnly = false
        empFilter.clear()
        statusFilter.clear()
        dayFrom = null
        dayTo = null
        onlyLate = false
        onlyMissingOut = false
        onlyCompOff = false
    }

    private fun shiftMonth(delta: Long) {
        month = month.plusMonths(delta)
        clearFilters()
        load()
    }

    /* ------------------------------------------------------------ controls (header + filters) */

    private fun renderControls() {
        if (!::controls.isInitialized) return
        controls.removeAllViews()

        val head = row()
        head.addView(txt(
            if (isHr) "Everyone in your branches. HR can correct any day or add a missing one."
            else "The people who report to you. You can approve or correct days that are not approved yet.",
            13f, "#64748B"
        ).grow())
        if (isHr) head.addView(button("+ Add or correct a day") { openAddDay() })
        controls.addView(head)

        val card = card()

        // Month switcher
        val monthRow = row()
        monthRow.addView(button("←", "#334155", filled = false) { shiftMonth(-1) })
        monthRow.addView(txt(month.atDay(1).format(monthFormat), 15f, "#1E293B", bold = true).apply {
            gravity = Gravity.CENTER
        }.grow())
        monthRow.addView(button("→", "#334155", filled = false) { shiftMonth(1) })
        card.addView(monthRow)

        // All days / Pending approval
        val pendingCount = rows.count { it.approved == false }
        val tabs = row()
        tabs.addView(tab("All days", !pendingOnly) { pendingOnly = false; renderControls(); renderTable() })
        tabs.addView(tab("Pending approval ($pendingCount)", pendingOnly) { pendingOnly = true; renderControls(); renderTable() })
        card.addView(tabs)

        // Employee and status pickers
        val pickers = row()
        pickers.addView(filterButton(
            label = "Employees",
            value = if (empFilter.isEmpty()) "All employees" else "${empFilter.size} selected"
        ) { pickEmployees() })
        pickers.addView(filterButton(
            label = "Status",
            value = if (statusFilter.isEmpty()) "Any status" else "${statusFilter.size} selected"
        ) { pickStatuses() })
        card.addView(pickers)

        // Day range within the month
        val range = row()
        range.addView(fieldLabel("From day"))
        range.addView(dateField(dayFrom ?: month.atDay(1), month.atDay(1), month.atEndOfMonth()) {
            dayFrom = it
            renderControls()
            renderTable()
        }.grow())
        range.addView(txt("  to  ", 13f, "#64748B"))
        range.addView(dateField(dayTo ?: month.atEndOfMonth(), month.atDay(1), month.atEndOfMonth()) {
            dayTo = it
            renderControls()
            renderTable()
        }.grow())
        card.addView(range)

        // Quick checks
        val only = row()
        only.addView(txt("Only", 12f, "#64748B", bold = true))
        only.addView(tab("Late", onlyLate) { onlyLate = !onlyLate; renderControls(); renderTable() })
        only.addView(tab("Missing OUT", onlyMissingOut) { onlyMissingOut = !onlyMissingOut; renderControls(); renderTable() })
        only.addView(tab("Comp off given", onlyCompOff) { onlyCompOff = !onlyCompOff; renderControls(); renderTable() })
        card.addView(only)

        // Count and clear
        val footer = row()
        if (filtersOn()) footer.addView(action("Clear all") { clearFilters(); renderControls(); renderTable() })
        footer.addView(txt(
            if (rows.isEmpty()) "" else "Showing ${visibleRows().size} of ${rows.size} days",
            12f, "#64748B"
        ).apply { gravity = Gravity.END }.grow())
        card.addView(footer)

        controls.addView(card)
    }

    /** A labelled picker button: shows the label and the current choice. */
    private fun filterButton(label: String, value: String, onClick: () -> Unit): TextView =
        txt("$label: $value", 13f, "#1E293B", bold = true).apply {
            setPadding(dp(12), dp(10), dp(12), dp(10))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                setColor(Color.WHITE)
                setStroke(dp(1), Color.parseColor("#CBD5E1"))
            }
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                .apply { setMargins(0, dp(8), dp(8), 0) }
            setOnClickListener { onClick() }
        }

    private fun pickEmployees() {
        val options = rows.distinctBy { it.employeeId }
            .map { it.employeeId.toString() to "${it.employeeName.orEmpty()} (${it.employeeCode.orEmpty()})" }
            .sortedBy { it.second }
        multiSelect("Employees", options, empFilter) { renderControls(); renderTable() }
    }

    private fun pickStatuses() {
        val options = statuses.map { (it.code.orEmpty()) to (it.name ?: it.code.orEmpty()) }
        multiSelect("Status", options, statusFilter) { renderControls(); renderTable() }
    }

    private fun multiSelect(title: String, options: List<Pair<String, String>>, selected: MutableSet<String>, onDone: () -> Unit) {
        if (options.isEmpty()) {
            toast("Nothing to choose yet")
            return
        }
        val checked = options.map { selected.contains(it.first) }.toBooleanArray()
        AlertDialog.Builder(this)
            .setTitle(title)
            .setMultiChoiceItems(options.map { it.second }.toTypedArray(), checked) { _, which, isChecked ->
                checked[which] = isChecked
            }
            .setNegativeButton("Cancel", null)
            .setPositiveButton("Done") { _, _ ->
                selected.clear()
                options.forEachIndexed { index, option -> if (checked[index]) selected.add(option.first) }
                onDone()
            }
            .show()
    }

    /* ------------------------------------------------------------ table */

    private fun renderTable() {
        if (!::results.isInitialized) return
        results.removeAllViews()
        if (rows.isEmpty()) {
            results.addView(emptyState("No attendance this month."))
            return
        }
        val shown = visibleRows().sortedWith(compareBy<TeamAttendanceRow>({ it.date }, { it.employeeName }))
        if (shown.isEmpty()) {
            results.addView(emptyState("Nothing matches these filters."))
            return
        }

        val table = TableLayout(this).apply {
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(4), dp(4), dp(4), dp(4))
        }
        table.addView(TableRow(this).apply {
            setBackgroundColor(Color.parseColor("#F1F5F9"))
            setPadding(dp(4), dp(10), dp(4), dp(10))
            listOf("Date", "Employee", "Status", "In", "Out", "Late", "Worked", "Actions").forEach {
                addView(cell(it, "#475569", bold = true))
            }
        })
        shown.forEach { table.addView(dataRow(it)) }

        results.addView(HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = false
            addView(table)
        })
        results.addView(txt("Approve accepts a day as it is. Edit changes its times, status or comp off.", 12f, "#64748B").apply {
            setPadding(0, dp(8), 0, 0)
        })
    }

    private fun dataRow(r: TeamAttendanceRow): TableRow = TableRow(this).apply {
        setPadding(dp(4), dp(10), dp(4), dp(10))
        addView(cell(formatDay(r.date)))
        addView(cell("${r.employeeName.orEmpty()}\n${r.employeeCode.orEmpty()}"))
        val pending = if (r.approved == false) " · Pending" else ""
        addView(cell((r.statusName ?: r.statusCode.orEmpty()) + pending, r.statusColor ?: "#334155", bold = true))
        addView(cell(hm(r.inLocal), mono = true))
        addView(cell(hm(r.outLocal), mono = true))
        addView(cell((r.lateMinutes ?: 0).takeIf { it > 0 }?.let { "$it min" } ?: "—"))
        addView(cell(minutesText(r.workedMinutes)))
        addView(LinearLayout(this@TeamAttendanceActivity).apply {
            orientation = LinearLayout.HORIZONTAL
            setPadding(dp(8), 0, dp(8), 0)
            if (r.approved == false) addView(action("Approve", "#16A34A") { openEdit(r) })
            if (isHr || r.approved == false) {
                addView(action("Edit") { openEdit(r) })
            } else {
                addView(txt("Approved", 12f, "#94A3B8"))
            }
        })
    }

    private fun cell(value: String, color: String = "#1E293B", bold: Boolean = false, mono: Boolean = false): TextView =
        txt(value, 13f, color, bold = bold, mono = mono).apply {
            setPadding(dp(8), 0, dp(8), 0)
            minWidth = dp(64)
        }

    /** Local time as HH:mm. Accepts either a ready HH:mm or a full timestamp. */
    private fun hm(v: String?): String = when {
        v.isNullOrBlank() -> "—"
        v.length >= 5 && v[2] == ':' -> v.take(5)
        else -> clockOf(v)
    }

    /* ------------------------------------------------------------ edit / approve */

    private fun openEdit(r: TeamAttendanceRow) {
        var inTime = hm(r.inLocal).takeIf { it != "—" }.orEmpty()
        var outTime = hm(r.outLocal).takeIf { it != "—" }.orEmpty()
        var status = r.statusCode.orEmpty()
        var compOff = r.hasCompOff == true
        val hadCompOff = r.hasCompOff == true

        val body = column()
        body.addView(fieldLabel("IN time"))
        body.addView(timeField(inTime) { inTime = it })
        body.addView(fieldLabel("OUT time"))
        body.addView(timeField(outTime) { outTime = it })

        // Comp off applies only to a day worked on a holiday or weekly off, or to one that already has it.
        val compOffBox = checkBox("Eligible for comp off", compOff, hadCompOff || status in COMP_OFF_STATUSES) { compOff = it }
        body.addView(fieldLabel("Status"))
        body.addView(statusChoice(status) {
            status = it
            compOffBox.isEnabled = hadCompOff || it in COMP_OFF_STATUSES
        })
        body.addView(txt("Leave the status empty to work it out from the times.", 12f, "#64748B"))
        body.addView(fieldLabel("Remarks"))
        val remarks = input("Optional")
        body.addView(remarks)
        body.addView(compOffBox)

        formDialog("${r.employeeName.orEmpty()} · ${formatDay(r.date)}", "Save and approve", body) {
            save(
                r.employeeId,
                r.date.orEmpty().take(10),
                EditAttendanceRequest(
                    inTime = inTime.takeIf { it.isNotEmpty() },
                    outTime = outTime.takeIf { it.isNotEmpty() },
                    statusCode = status.takeIf { it.isNotEmpty() },
                    remarks = remarks.text.toString().trim().takeIf { it.isNotEmpty() },
                    compOffEligible = compOff
                )
            )
            true
        }
    }

    private fun statusChoice(initial: String, onPick: (String) -> Unit): TextView {
        val options = statuses.map { (it.code.orEmpty()) to (it.name ?: it.code.orEmpty()) }
        return choiceField(initial, options, onPick)
    }

    /** HR: pick any employee, then a date, status and times. */
    private fun openAddDay() {
        var employee: EmployeeItem? = null
        val found = mutableListOf<EmployeeItem>()
        var pickedDate = LocalDate.now()
        var status = statuses.firstOrNull()?.code.orEmpty()
        var inTime = ""
        var outTime = ""

        val body = column()
        body.addView(fieldLabel("Employee"))
        val search = input("Name or employee code")
        body.addView(search)
        val pickHolder = column()
        body.addView(button("Search", filled = false) {
            val token = accessToken() ?: return@button
            lifecycleScope.launch {
                try {
                    val response = RetrofitClient.apiService.getEmployees(
                        "Bearer $token",
                        search.text.toString().trim().takeIf { it.isNotEmpty() },
                        20,
                        true
                    )
                    found.clear()
                    found.addAll(response.body()?.data.orEmpty())
                    employee = found.firstOrNull()
                    pickHolder.removeAllViews()
                    if (found.isEmpty()) {
                        pickHolder.addView(txt("No employees found", 13f, "#64748B"))
                    } else {
                        val options = found.map {
                            it.id.toString() to "${it.employeeCode.orEmpty()}  ${it.profile?.name.orEmpty()} ${it.profile?.lastName.orEmpty()}".trim()
                        }
                        pickHolder.addView(choiceField(options.first().first, options) { id ->
                            employee = found.first { it.id.toString() == id }
                        })
                    }
                } catch (e: Exception) {
                    showError("Error: ${e.message}")
                }
            }
        })
        body.addView(pickHolder)

        body.addView(fieldLabel("Date"))
        body.addView(dateField(pickedDate) { pickedDate = it })
        body.addView(fieldLabel("Status"))
        body.addView(statusChoice(status) { status = it })
        body.addView(fieldLabel("IN time"))
        body.addView(timeField("") { inTime = it })
        body.addView(fieldLabel("OUT time"))
        body.addView(timeField("") { outTime = it })
        body.addView(fieldLabel("Remarks"))
        val remarks = input("Optional")
        body.addView(remarks)

        formDialog("Add or correct a day", "Save", body) {
            val chosen = employee
            if (chosen == null) {
                toast("Search and choose an employee first")
                return@formDialog false
            }
            save(
                chosen.id,
                pickedDate.toString(),
                EditAttendanceRequest(
                    inTime = inTime.takeIf { it.isNotEmpty() },
                    outTime = outTime.takeIf { it.isNotEmpty() },
                    statusCode = status.takeIf { it.isNotEmpty() },
                    remarks = remarks.text.toString().trim().takeIf { it.isNotEmpty() }
                )
            )
            true
        }
    }

    private fun save(employeeId: Int, date: String, body: EditAttendanceRequest) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.editAttendance("Bearer $token", employeeId, date, body)
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError(apiError(response))
                    return@launch
                }
                hideError()
                val granted = response.body()?.data?.compOffGranted == true
                toast(if (granted) "Saved and approved. Comp off credited." else "Saved and approved")
                load()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    companion object {
        private val COMP_OFF_STATUSES = listOf("WORKED_ON_HOLIDAY", "WORKED_ON_WEEKLY_OFF")
        private val monthFormat: DateTimeFormatter = DateTimeFormatter.ofPattern("MMMM yyyy", Locale.ENGLISH)
    }
}
