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

        // ---- Row 1: subtitle + optional "Add or correct" button ----
        val head = row().apply { setPadding(0, 0, 0, dp(12)) }
        head.addView(txt(
            if (isHr) "Every one in your branches. HR can correct any day or odd a missing one."
            else "The people who report to you. Approve or correct days not yet approved.",
            13f, "#64748B"
        ).grow())
        if (isHr) {
            head.addView(TextView(this).apply {
                text = "+ Add or correct a day"
                textSize = 13f
                setTypeface(null, android.graphics.Typeface.BOLD)
                setTextColor(Color.WHITE)
                gravity = Gravity.CENTER
                setPadding(dp(12), dp(10), dp(12), dp(10))
                background = GradientDrawable().apply {
                    shape = GradientDrawable.RECTANGLE
                    cornerRadius = dp(8).toFloat()
                    setColor(Color.parseColor("#2563EB"))
                }
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                    .apply { marginStart = dp(10) }
                setOnClickListener { openAddDay() }
            })
        }
        controls.addView(head)

        // ---- Row 2: month navigator ----
        val monthRow = row().apply { gravity = Gravity.CENTER_VERTICAL; setPadding(0, 0, 0, dp(14)) }
        val navBtn = { label: String, onClick: () -> Unit ->
            TextView(this).apply {
                text = label
                textSize = 18f
                setTextColor(Color.parseColor("#64748B"))
                setPadding(dp(12), dp(6), dp(12), dp(6))
                background = GradientDrawable().apply {
                    shape = GradientDrawable.RECTANGLE
                    cornerRadius = dp(8).toFloat()
                    setColor(Color.parseColor("#F1F5F9"))
                }
                setOnClickListener { onClick() }
            }
        }
        monthRow.addView(navBtn("‹") { shiftMonth(-1) })
        monthRow.addView(LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            addView(TextView(this@TeamAttendanceActivity).apply {
                text = "📅  "
                textSize = 15f
            })
            addView(txt(month.atDay(1).format(monthFormat), 16f, "#1E293B", bold = true).apply {
                gravity = Gravity.CENTER
            })
        })
        monthRow.addView(navBtn("›") { shiftMonth(1) })
        controls.addView(monthRow)

        // ---- Row 3: All days / Pending approval pill tabs ----
        val pendingCount = rows.count { it.approved == false }
        val tabsRow = row().apply { setPadding(0, 0, 0, dp(14)) }
        tabsRow.addView(pendingPillTab("All days", !pendingOnly) { pendingOnly = false; renderControls(); renderTable() })
        tabsRow.addView(pendingPillTab("Pending approval ($pendingCount)", pendingOnly) { pendingOnly = true; renderControls(); renderTable() })
        controls.addView(tabsRow)

        // ---- Filter card ----
        val filterCard = card()

        // Row: Employees | Status
        val pickersRow = row()
        pickersRow.addView(labeledPicker(
            label = "Employees",
            value = if (empFilter.isEmpty()) "All employees" else "${empFilter.size} selected",
            icon = "👥"
        ) { pickEmployees() })
        pickersRow.addView(labeledPicker(
            label = "Status",
            value = if (statusFilter.isEmpty()) "Any status" else "${statusFilter.size} selected",
            icon = "≡"
        ) { pickStatuses() })
        filterCard.addView(pickersRow)

        // Row: From day | To day
        val rangeRow = row().apply {
            (layoutParams as? LinearLayout.LayoutParams)?.topMargin = dp(10)
        }
        val fromCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                .apply { marginEnd = dp(8) }
        }
        fromCol.addView(txt("From day", 11f, "#64748B").apply { setPadding(0, 0, 0, dp(3)) })
        fromCol.addView(dateField(dayFrom ?: month.atDay(1), month.atDay(1), month.atEndOfMonth()) {
            dayFrom = it; renderControls(); renderTable()
        })
        rangeRow.addView(fromCol)
        val toCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        toCol.addView(txt("To day", 11f, "#64748B").apply { setPadding(0, 0, 0, dp(3)) })
        toCol.addView(dateField(dayTo ?: month.atEndOfMonth(), month.atDay(1), month.atEndOfMonth()) {
            dayTo = it; renderControls(); renderTable()
        })
        rangeRow.addView(toCol)
        filterCard.addView(rangeRow)

        // Row: "Only" quick-filter chips
        val onlyRow = row().apply {
            (layoutParams as? LinearLayout.LayoutParams)?.topMargin = dp(10)
            gravity = Gravity.CENTER_VERTICAL
        }
        onlyRow.addView(txt("Only", 12f, "#64748B").apply {
            setPadding(0, 0, dp(8), 0)
        })
        onlyRow.addView(onlyChip("Late", onlyLate) { onlyLate = !onlyLate; renderControls(); renderTable() })
        onlyRow.addView(onlyChip("Missing OUT", onlyMissingOut) { onlyMissingOut = !onlyMissingOut; renderControls(); renderTable() })
        onlyRow.addView(onlyChip("Comp off given", onlyCompOff) { onlyCompOff = !onlyCompOff; renderControls(); renderTable() })
        filterCard.addView(onlyRow)

        // Count / clear row
        if (filtersOn() || rows.isNotEmpty()) {
            val footerRow = row().apply { (layoutParams as? LinearLayout.LayoutParams)?.topMargin = dp(8) }
            if (filtersOn()) footerRow.addView(action("Clear all") { clearFilters(); renderControls(); renderTable() })
            footerRow.addView(txt(
                if (rows.isEmpty()) "" else "Showing ${visibleRows().size} of ${rows.size} days",
                12f, "#64748B"
            ).apply { gravity = Gravity.END }.grow())
            filterCard.addView(footerRow)
        }

        controls.addView(filterCard)
    }

    /** Filled (blue) or outline pill for the All days / Pending tabs. */
    private fun pendingPillTab(label: String, active: Boolean, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 13f
            setTypeface(null, if (active) android.graphics.Typeface.BOLD else android.graphics.Typeface.NORMAL)
            setTextColor(Color.parseColor(if (active) "#FFFFFF" else "#334155"))
            gravity = Gravity.CENTER
            setPadding(dp(16), dp(8), dp(16), dp(8))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(20).toFloat()
                if (active) setColor(Color.parseColor("#2563EB"))
                else {
                    setColor(Color.WHITE)
                    setStroke(dp(1), Color.parseColor("#CBD5E1"))
                }
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { marginEnd = dp(8) }
            setOnClickListener { onClick() }
        }

    /** Labelled dropdown-style picker with icon and ▾. */
    private fun labeledPicker(label: String, value: String, icon: String, onClick: () -> Unit): LinearLayout {
        val col = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                .apply { marginEnd = dp(8) }
        }
        col.addView(txt(label, 11f, "#64748B").apply { setPadding(0, 0, 0, dp(3)) })
        val picker = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(10), dp(10), dp(10), dp(10))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                setColor(Color.WHITE)
                setStroke(dp(1), Color.parseColor("#CBD5E1"))
            }
            setOnClickListener { onClick() }
        }
        picker.addView(txt("$icon  ", 13f, "#64748B"))
        picker.addView(txt(value, 13f, "#1E293B").apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        picker.addView(txt("  ▾", 13f, "#64748B"))
        col.addView(picker)
        return col
    }

    /** Outline chip for "Only" quick filters; fills blue when active. */
    private fun onlyChip(label: String, active: Boolean, onClick: () -> Unit): TextView =
        TextView(this).apply {
            text = label
            textSize = 12f
            setTypeface(null, if (active) android.graphics.Typeface.BOLD else android.graphics.Typeface.NORMAL)
            setTextColor(Color.parseColor(if (active) "#2563EB" else "#334155"))
            gravity = Gravity.CENTER
            setPadding(dp(12), dp(6), dp(12), dp(6))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(16).toFloat()
                setColor(if (active) Color.parseColor("#EFF6FF") else Color.WHITE)
                setStroke(dp(1), Color.parseColor(if (active) "#2563EB" else "#CBD5E1"))
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { marginEnd = dp(8) }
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

        val tableScroll = HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = true
            isScrollbarFadingEnabled = false
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            addView(table)
        }
        results.addView(tableScroll)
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
                val response = withLoader("Saving…") {
                    RetrofitClient.apiService.editAttendance("Bearer $token", employeeId, date, body)
                }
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
