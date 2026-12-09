package com.emqube.hrms

import android.app.DatePickerDialog
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.LeaveApplicationItem
import com.emqube.hrms.network.LeaveBalanceItem
import com.emqube.hrms.network.LeavePreviewItem
import com.emqube.hrms.network.LeaveRequestBody
import com.emqube.hrms.network.LeaveTypeItem
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.Locale

/**
 * The employee's own leave (pages/leave/my.tsx): balances, apply, edit while pending, cancel.
 */
class MyLeaveActivity : BaseScreenActivity() {

    private var types: List<LeaveTypeItem> = emptyList()
    private var balances: List<LeaveBalanceItem> = emptyList()
    private var applications: List<LeaveApplicationItem> = emptyList()
    private var filteredApplications: List<LeaveApplicationItem> = emptyList()

    // Filter state
    private var filterFromDate: LocalDate = LocalDate.now().withDayOfMonth(1)
    private var filterToDate: LocalDate = LocalDate.now().withDayOfMonth(LocalDate.now().lengthOfMonth())
    private var filterTypeId: Int? = null   // null = all
    private var filterStatus: String? = null // null = all

    // Views
    private lateinit var balanceTilesRow: LinearLayout
    private lateinit var requestsContainer: LinearLayout
    private lateinit var tvDateRange: TextView
    private lateinit var tvLeaveType: TextView
    private lateinit var tvStatus: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("My leave")

        // Apply for leave button in toolbar
        toolbar.inflateMenu(R.menu.menu_my_leave)
        toolbar.setOnMenuItemClickListener { item ->
            if (item.itemId == R.id.action_apply_leave) { openForm(null); true } else false
        }

        buildUI()
        loadTypes()
        reloadAll()
    }

    private fun buildUI() {
        // Subtitle
        add(txt("View, track and manage your leave requests for the selected period.", 14f, "#64748B")
            .apply { setPadding(0, dp(4), 0, dp(16)) })

        // ---- Filter card ----
        val filterCard = card()

        // Date range row label
        filterCard.addView(txt("Date range", 12f, "#64748B").apply { setPadding(0, 0, 0, dp(4)) })

        // Date range picker button
        val dateRangeRow = row().apply { setBackgroundResource(R.drawable.bg_field); setPadding(dp(12), dp(10), dp(12), dp(10)) }
        dateRangeRow.addView(txt("📅", 15f, "#334155").apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT).apply { marginEnd = dp(8) }
        })
        tvDateRange = txt(formatDateRange(), 14f, "#0F172A").apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        dateRangeRow.addView(tvDateRange)
        dateRangeRow.addView(txt("▾", 14f, "#64748B"))
        dateRangeRow.setOnClickListener { pickDateRange() }
        filterCard.addView(dateRangeRow.apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { setMargins(0, 0, 0, dp(12)) }
        })

        // Leave type + Status row
        val dropdownRow = row()
        val typeCol = column().apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply { marginEnd = dp(8) }
        }
        typeCol.addView(txt("Leave type", 12f, "#64748B").apply { setPadding(0, 0, 0, dp(4)) })
        tvLeaveType = dropdownBtn("All leave types")
        tvLeaveType.setOnClickListener { pickLeaveType() }
        typeCol.addView(tvLeaveType)
        dropdownRow.addView(typeCol)

        val statusCol = column().apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        statusCol.addView(txt("Status", 12f, "#64748B").apply { setPadding(0, 0, 0, dp(4)) })
        tvStatus = dropdownBtn("All statuses")
        tvStatus.setOnClickListener { pickStatus() }
        statusCol.addView(tvStatus)
        dropdownRow.addView(statusCol)

        filterCard.addView(dropdownRow)
        add(filterCard)

        // ---- Leave balance card ----
        val balanceCard = card()
        val balanceHeader = row()
        balanceHeader.addView(txt("🕐", 16f, "#2563EB").apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT).apply { marginEnd = dp(6) }
        })
        balanceHeader.addView(txt("Leave balance", 15f, "#1E293B", bold = true).apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        balanceHeader.addView(txt("›", 18f, "#2563EB"))
        balanceCard.addView(balanceHeader)

        balanceTilesRow = row().apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { topMargin = dp(12) }
        }
        balanceCard.addView(balanceTilesRow)
        add(balanceCard)

        // ---- My leave requests table ----
        add(txt("My leave requests", 16f, "#1E293B", bold = true).apply { setPadding(0, dp(4), 0, dp(10)) })

        // Table header
        add(tableHeader())

        // Rows container
        requestsContainer = column()
        add(requestsContainer)
    }

    private fun tableHeader(): LinearLayout {
        val header = row().apply {
            setBackgroundColor(Color.parseColor("#F8FAFC"))
            setPadding(dp(12), dp(8), dp(12), dp(8))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                setColor(Color.parseColor("#F1F5F9"))
            }
        }
        header.addView(colHeader("Type", 0.18f))
        header.addView(colHeader("Dates", 0.32f))
        header.addView(colHeader("Days", 0.12f))
        header.addView(colHeader("Status", 0.26f))
        header.addView(colHeader("Note", 0.12f))
        return header
    }

    private fun colHeader(text: String, weight: Float): TextView =
        txt(text, 11f, "#94A3B8", bold = true).apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, weight)
            letterSpacing = 0.05f
        }

    /* ------------------------------------------------------------ data loading */

    private fun loadTypes() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMyLeaveTypes("Bearer $token")
                if (response.code() == 401) { sessionExpired(); return@launch }
                types = response.body()?.data.orEmpty()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun reloadAll() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val balanceResponse = RetrofitClient.apiService.getMyBalances("Bearer $token")
                val leaveResponse = RetrofitClient.apiService.getMyLeave("Bearer $token")
                if (balanceResponse.code() == 401 || leaveResponse.code() == 401) { sessionExpired(); return@launch }
                if (!balanceResponse.isSuccessful || !leaveResponse.isSuccessful) {
                    val code = if (!balanceResponse.isSuccessful) balanceResponse.code() else leaveResponse.code()
                    if (code == 403) {
                        showError("Your account is not linked to an active employee record")
                    } else {
                        showError("Could not load leave: ${balanceResponse.code()} / ${leaveResponse.code()}")
                    }
                    return@launch
                }
                hideError()
                balances = balanceResponse.body()?.data.orEmpty()
                applications = leaveResponse.body()?.data.orEmpty().sortedByDescending { it.fromDate.orEmpty() }
                renderBalances()
                applyFilters()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ rendering */

    private fun renderBalances() {
        balanceTilesRow.removeAllViews()
        val tracked = balances.filter { it.balanceTracking == true }
        if (tracked.isEmpty()) {
            balanceTilesRow.addView(txt("No balances", 13f, "#64748B"))
            return
        }
        val tileColors = listOf("#EFF6FF" to "#2563EB", "#F0FDF4" to "#16A34A", "#F5F3FF" to "#7C3AED", "#FFF7ED" to "#EA580C")
        tracked.forEachIndexed { i, b ->
            val (bg, fg) = tileColors[i % tileColors.size]
            val tile = balanceTile(
                label = abbreviate(b.name),
                days = fmt(b.available ?: b.balance),
                bgColor = bg,
                textColor = fg,
                weight = 1f / tracked.size.coerceAtLeast(1)
            )
            if (i > 0) tile.apply {
                (layoutParams as LinearLayout.LayoutParams).marginStart = dp(8)
            }
            balanceTilesRow.addView(tile)
        }
    }

    private fun balanceTile(label: String, days: String, bgColor: String, textColor: String, weight: Float): LinearLayout =
        LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setPadding(dp(8), dp(12), dp(8), dp(12))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(10).toFloat()
                setColor(Color.parseColor(bgColor))
            }
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, weight)
            addView(txt(label, 13f, textColor, bold = true).apply { gravity = Gravity.CENTER })
            addView(txt(days, 24f, textColor, bold = true).apply { gravity = Gravity.CENTER })
            addView(txt("days", 12f, textColor).apply { gravity = Gravity.CENTER })
        }

    private fun applyFilters() {
        val fromStr = filterFromDate.toString()
        val toStr = filterToDate.toString()
        filteredApplications = applications.filter { a ->
            val inRange = (a.fromDate ?: "") <= toStr && (a.toDate ?: a.fromDate ?: "") >= fromStr
            val typeMatch = filterTypeId == null || a.leaveType?.id == filterTypeId
            val statusMatch = filterStatus == null || a.status == filterStatus
            inRange && typeMatch && statusMatch
        }
        renderApplications()
    }

    private fun renderApplications() {
        requestsContainer.removeAllViews()
        if (filteredApplications.isEmpty()) {
            requestsContainer.addView(emptyState("No leave requests for this period."))
            return
        }
        filteredApplications.forEachIndexed { index, a ->
            requestsContainer.addView(tableRow(a, index % 2 == 1))
            // Thin divider between rows
            if (index < filteredApplications.size - 1) {
                requestsContainer.addView(View(this).apply {
                    setBackgroundColor(Color.parseColor("#F1F5F9"))
                    layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
                })
            }
        }
    }

    private fun tableRow(a: LeaveApplicationItem, shaded: Boolean): LinearLayout {
        val rowBg = if (shaded) "#FAFAFA" else "#FFFFFF"
        val tableRow = row().apply {
            setBackgroundColor(Color.parseColor(rowBg))
            setPadding(dp(12), dp(12), dp(12), dp(12))
        }

        // Type badge
        val typeCode = abbreviate(a.leaveType?.name)
        val typeColor = leaveTypeColor(a.leaveType?.id)
        val typeBadge = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.18f)
        }
        typeBadge.addView(TextView(this).apply {
            text = typeCode
            setTextColor(Color.parseColor(typeColor.second))
            textSize = 12f
            setTypeface(null, Typeface.BOLD)
            gravity = Gravity.CENTER
            setPadding(dp(8), dp(4), dp(8), dp(4))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(6).toFloat()
                setColor(Color.parseColor(typeColor.first))
            }
        })
        tableRow.addView(typeBadge)

        // Dates
        val dateStr = when {
            a.toDate != null && a.toDate != a.fromDate -> "${shortDate(a.fromDate)}\n– ${shortDate(a.toDate)}"
            !a.halfDayPart.isNullOrBlank() -> "${shortDate(a.fromDate)}\n(${a.halfDayPart.lowercase().replace("_", " ")})"
            else -> shortDate(a.fromDate)
        }
        tableRow.addView(txt(dateStr, 12f, "#334155").apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.32f)
        })

        // Days
        tableRow.addView(txt(fmt(a.totalDays), 13f, "#1E293B", bold = true).apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.12f)
            gravity = Gravity.CENTER
        })

        // Status badge
        val (statusIcon, statusText, statusBg, statusFg) = statusDetails(a.status)
        val statusBadge = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.26f)
            setPadding(dp(4), dp(3), dp(4), dp(3))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(20).toFloat()
                setColor(Color.parseColor(statusBg))
            }
        }
        statusBadge.addView(txt(statusIcon, 11f, statusFg).apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT).apply { marginEnd = dp(2) }
        })
        statusBadge.addView(txt(statusText, 10f, statusFg, bold = true))
        tableRow.addView(statusBadge)

        // Note icon — opens modal on click
        val noteText = a.decisionNote?.takeIf { it.isNotBlank() } ?: a.reason?.takeIf { it.isNotBlank() }
        val noteCell = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 0.12f)
        }
        if (noteText != null) {
            val noteBtn = txt("💬", 18f, "#2563EB").apply {
                gravity = Gravity.CENTER
                setOnClickListener { showNoteModal(a, noteText) }
            }
            noteCell.addView(noteBtn)
        } else {
            noteCell.addView(txt("—", 13f, "#CBD5E1").apply { gravity = Gravity.CENTER })
        }
        tableRow.addView(noteCell)

        return tableRow
    }

    private fun showNoteModal(a: LeaveApplicationItem, note: String) {
        val container = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(20), dp(16), dp(20), dp(8))
        }

        // Leave type + date header
        val dateRange = when {
            a.toDate != null && a.toDate != a.fromDate -> "${formatDay(a.fromDate)} to ${formatDay(a.toDate)}"
            else -> formatDay(a.fromDate)
        }
        container.addView(txt("${a.leaveType?.name.orEmpty()} · $dateRange", 13f, "#64748B").apply {
            setPadding(0, 0, 0, dp(12))
        })

        // Reason section
        if (!a.reason.isNullOrBlank()) {
            container.addView(txt("Reason", 12f, "#94A3B8", bold = true).apply { setPadding(0, 0, 0, dp(4)) })
            container.addView(txt(a.reason, 14f, "#1E293B").apply {
                setPadding(0, 0, 0, dp(12))
            })
        }

        // Decision note section (manager's note)
        if (!a.decisionNote.isNullOrBlank()) {
            container.addView(txt("Manager note", 12f, "#94A3B8", bold = true).apply { setPadding(0, 0, 0, dp(4)) })
            container.addView(txt(a.decisionNote, 14f, "#1E293B"))
        }

        AlertDialog.Builder(this)
            .setTitle("Note")
            .setView(ScrollView(this).apply { addView(container) })
            .setPositiveButton("Close", null)
            .show()
    }

    /* ------------------------------------------------------------ filters */

    private fun pickDateRange() {
        // Pick FROM first, then TO
        DatePickerDialog(
            this,
            { _, y, m, d ->
                filterFromDate = LocalDate.of(y, m + 1, d)
                DatePickerDialog(
                    this,
                    { _, y2, m2, d2 ->
                        filterToDate = LocalDate.of(y2, m2 + 1, d2)
                        if (filterToDate.isBefore(filterFromDate)) filterToDate = filterFromDate
                        tvDateRange.text = formatDateRange()
                        applyFilters()
                    },
                    filterToDate.year, filterToDate.monthValue - 1, filterToDate.dayOfMonth
                ).apply { setTitle("To date") }.show()
            },
            filterFromDate.year, filterFromDate.monthValue - 1, filterFromDate.dayOfMonth
        ).apply { setTitle("From date") }.show()
    }

    private fun pickLeaveType() {
        val options = listOf(null to "All leave types") + types.map { it.id to (it.name ?: it.code.orEmpty()) }
        AlertDialog.Builder(this)
            .setItems(options.map { it.second }.toTypedArray()) { _, which ->
                filterTypeId = options[which].first
                tvLeaveType.text = options[which].second
                applyFilters()
            }.show()
    }

    private fun pickStatus() {
        val options = listOf(
            null to "All statuses",
            "PENDING" to "Pending",
            "APPROVED" to "Approved",
            "REJECTED" to "Rejected",
            "CANCELLED" to "Cancelled"
        )
        AlertDialog.Builder(this)
            .setItems(options.map { it.second }.toTypedArray()) { _, which ->
                filterStatus = options[which].first
                tvStatus.text = options[which].second
                applyFilters()
            }.show()
    }

    /* ------------------------------------------------------------ leave form (unchanged logic) */

    private fun openForm(editing: LeaveApplicationItem?) {
        if (types.isEmpty()) { toast("No leave types available yet"); return }

        var typeId = editing?.leaveType?.id ?: types.first().id
        var from: LocalDate = parseDate(editing?.fromDate) ?: LocalDate.now()
        var to: LocalDate = parseDate(editing?.toDate) ?: from
        var half = editing?.halfDayPart.orEmpty()
        var variant = editing?.variant.orEmpty()
        var eventDate: LocalDate? = null
        val reason = input("Reason (optional)", editing?.reason.orEmpty(), multiline = true)
        val previewLabel = txt("", 13f, "#334155")

        fun typeOf(): LeaveTypeItem? = types.firstOrNull { it.id == typeId }

        val form = column()
        val extras = column()
        var toField: TextView? = null

        fun buildExtras() {
            extras.removeAllViews()
            val t = typeOf() ?: return
            if (from == to && t.allowHalfDay == true) {
                extras.addView(fieldLabel("Half day"))
                extras.addView(choiceField(half, listOf(
                    "" to "Full day", "FIRST" to "First half", "SECOND" to "Second half"
                )) { half = it })
            }
            val variants = t.variants.orEmpty()
            if (variants.isNotEmpty()) {
                extras.addView(fieldLabel(t.variantLabel ?: "Choose one"))
                extras.addView(choiceField(variant, variants.map {
                    it.label.orEmpty() to "${it.label.orEmpty()} (up to ${it.maxDays} days)"
                }) { variant = it })
            }
            if (!t.eventLabel.isNullOrBlank()) {
                extras.addView(fieldLabel(t.eventLabel))
                extras.addView(dateField(eventDate ?: from) { eventDate = it })
            }
        }

        form.addView(fieldLabel("Leave type"))
        form.addView(choiceField(typeId.toString(), types.map { it.id.toString() to (it.name ?: it.code.orEmpty()) }) {
            typeId = it.toInt(); variant = ""; buildExtras()
        })
        form.addView(fieldLabel("From"))
        form.addView(dateField(from) {
            from = it
            if (to.isBefore(from)) { to = from; toField?.text = to.toString() }
            buildExtras()
        })
        form.addView(fieldLabel("To"))
        toField = dateField(to) {
            to = it
            if (to.isBefore(from)) { to = from; toField?.text = to.toString() }
            buildExtras()
        }
        form.addView(toField)
        form.addView(extras)
        form.addView(fieldLabel("Reason"))
        form.addView(reason)
        form.addView(button("Preview", filled = false) {
            previewRequest(LeaveRequestBody(
                leaveTypeId = typeId,
                fromDate = from.toString(),
                toDate = to.toString(),
                halfDayPart = half.takeIf { from == to && it.isNotEmpty() },
                eventDate = eventDate?.toString(),
                variant = variant.takeIf { it.isNotEmpty() },
            ), previewLabel)
        })
        form.addView(previewLabel)
        buildExtras()

        formDialog(if (editing == null) "Apply for leave" else "Edit leave", if (editing == null) "Send" else "Save", form) {
            if (typeOf() == null) { toast("Choose a leave type"); return@formDialog false }
            if (to.isBefore(from)) { toast("The end date cannot be before the start date"); return@formDialog false }
            submit(editing?.id, LeaveRequestBody(
                leaveTypeId = typeId,
                fromDate = from.toString(),
                toDate = to.toString(),
                halfDayPart = half.takeIf { from == to && it.isNotEmpty() },
                eventDate = eventDate?.toString(),
                variant = variant.takeIf { it.isNotEmpty() },
                reason = reason.text.toString().trim().takeIf { it.isNotEmpty() },
            ))
            true
        }
    }

    private fun previewRequest(req: LeaveRequestBody, label: TextView) {
        val token = accessToken() ?: return
        label.text = "Checking…"
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.previewLeave("Bearer $token", req)
                if (response.code() == 401) { sessionExpired(); return@launch }
                label.text = if (response.isSuccessful) previewText(response.body()?.data) else apiError(response)
            } catch (e: Exception) {
                label.text = "Error: ${e.message}"
            }
        }
    }

    private fun previewText(p: LeavePreviewItem?): String {
        if (p == null) return ""
        val lines = mutableListOf("Counts as ${fmt(p.totalDays)} day(s)")
        if ((p.sandwichDays ?: 0.0) > 0) lines += "includes ${fmt(p.sandwichDays)} sandwich day(s)"
        p.available?.let { lines += "Available: ${fmt(it)} day(s)" }
        if (p.enough == false) lines += "Not enough balance"
        if (p.requiresApproval == true) lines += "Needs approval"
        p.warnings.orEmpty().forEach { lines += it }
        return lines.joinToString("\n")
    }

    private fun submit(editingId: Int?, req: LeaveRequestBody) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = withLoader("Sending leave…") {
                    if (editingId == null)
                        RetrofitClient.apiService.applyLeave("Bearer $token", req)
                    else
                        RetrofitClient.apiService.updateLeave("Bearer $token", editingId, req)
                }
                if (response.code() == 401) { sessionExpired(); return@launch }
                if (!response.isSuccessful) { showError(apiError(response)); return@launch }
                hideError()
                toast(if (editingId == null) "Leave sent for approval" else "Leave changed. Waiting for approval.")
                reloadAll()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ helpers */

    private fun dropdownBtn(text: String): TextView = txt(text, 14f, "#0F172A").apply {
        setPadding(dp(12), dp(10), dp(12), dp(10))
        setBackgroundResource(R.drawable.bg_field)
        layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        // chevron
        setCompoundDrawablesWithIntrinsicBounds(0, 0, android.R.drawable.arrow_down_float, 0)
        compoundDrawablePadding = dp(4)
    }

    private fun statusDetails(status: String?): StatusInfo = when (status) {
        "PENDING"          -> StatusInfo("⏱", "Pending",  "#FEF3C7", "#B45309")
        "MANAGER_APPROVED" -> StatusInfo("✓", "Mgr OK",   "#DBEAFE", "#1D4ED8")
        "APPROVED"         -> StatusInfo("✓", "Approved", "#DCFCE7", "#16A34A")
        "REJECTED"         -> StatusInfo("✗", "Rejected", "#FEE2E2", "#DC2626")
        "CANCELLED"        -> StatusInfo("–", "Cancelled","#F1F5F9", "#64748B")
        else               -> StatusInfo("?", status.orEmpty(), "#F1F5F9", "#64748B")
    }

    private data class StatusInfo(val icon: String, val label: String, val bg: String, val fg: String)

    private val typeColorPalette = listOf(
        "#EFF6FF" to "#1D4ED8",
        "#F0FDF4" to "#15803D",
        "#F5F3FF" to "#6D28D9",
        "#FFF7ED" to "#C2410C",
        "#FDF4FF" to "#9333EA",
        "#F0FDFA" to "#0F766E"
    )
    private val typeColorMap = mutableMapOf<Int, Pair<String, String>>()

    private fun leaveTypeColor(id: Int?): Pair<String, String> {
        if (id == null) return typeColorPalette[0]
        return typeColorMap.getOrPut(id) { typeColorPalette[typeColorMap.size % typeColorPalette.size] }
    }

    private fun abbreviate(name: String?): String {
        if (name.isNullOrBlank()) return "?"
        val words = name.trim().split("\\s+".toRegex())
        return if (words.size >= 2) words.take(2).map { it.first().uppercaseChar() }.joinToString("")
        else name.take(2).uppercase()
    }

    private fun formatDateRange(): String {
        val fmt = DateTimeFormatter.ofPattern("MMM d, yyyy", Locale.ENGLISH)
        return "${filterFromDate.format(fmt)} – ${filterToDate.format(fmt)}"
    }

    private fun shortDate(date: String?): String {
        val d = parseDate(date) ?: return date.orEmpty()
        return d.format(DateTimeFormatter.ofPattern("MMM d, yyyy", Locale.ENGLISH))
    }

}
