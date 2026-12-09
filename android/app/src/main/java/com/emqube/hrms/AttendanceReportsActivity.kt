package com.emqube.hrms

import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.text.Editable
import android.text.TextWatcher
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import android.widget.HorizontalScrollView
import android.widget.LinearLayout
import android.widget.TextView
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.ExceptionRowItem
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.network.SummaryRowItem
import com.emqube.hrms.network.ReportSummary
import kotlinx.coroutines.launch
import java.time.LocalDate

/**
 * Attendance reports for managers and HR (pages/attendance/reports.tsx).
 */
class AttendanceReportsActivity : BaseScreenActivity() {

    private var from: LocalDate = LocalDate.now().withDayOfMonth(1)
    private var to: LocalDate = LocalDate.now().withDayOfMonth(LocalDate.now().lengthOfMonth())
    private var kind: String = "summary"
    private var searchQuery: String = ""

    private var summary: ReportSummary? = null
    private var exceptions: List<ExceptionRowItem> = emptyList()

    private lateinit var tabBar: LinearLayout
    private lateinit var results: LinearLayout
    private lateinit var tvDownload: TextView

    // Tab TextViews + indicator Views, parallel arrays
    private val tabViews = mutableListOf<TextView>()
    private val tabInds = mutableListOf<View>()

    private val reports = listOf(
        "summary"       to "Summary",
        "late"          to "Late",
        "short"         to "Short hours",
        "overtime"      to "Overtime",
        "missing-punch" to "Missing punch",
        "absent"        to "Absent",
        "pending"       to "Pending",
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("Attendance Reports")

        add(txt(
            "One line per employee for the period. Pick a period, then download it as a CSV file for Excel.",
            13f, "#64748B"
        ).apply { setPadding(0, dp(2), 0, dp(14)) })

        // ---- Scrollable tab bar ----
        tabBar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }
        reports.forEachIndexed { i, (key, label) ->
            val tv = TextView(this).apply {
                text = label
                textSize = 13f
                gravity = Gravity.CENTER
                setPadding(dp(4), dp(8), dp(4), dp(6))
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                    .apply { marginEnd = dp(24) }
            }
            val ind = View(this).apply {
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(2))
            }
            val container = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                addView(tv)
                addView(ind)
                setOnClickListener { switchTab(i, key) }
            }
            tabViews.add(tv)
            tabInds.add(ind)
            tabBar.addView(container)
        }
        styleAllTabs()

        val tabScroll = HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = false
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            addView(tabBar)
        }

        val arrowBtn = { label: String, onClick: () -> Unit ->
            TextView(this).apply {
                text = label
                textSize = 16f
                setTextColor(Color.parseColor("#64748B"))
                gravity = Gravity.CENTER
                setPadding(dp(8), dp(8), dp(8), dp(8))
                setOnClickListener { onClick() }
            }
        }
        val tabNavRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = android.view.Gravity.CENTER_VERTICAL
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }
        tabNavRow.addView(arrowBtn("‹") { tabScroll.smoothScrollBy(-dp(120), 0) })
        tabNavRow.addView(tabScroll)
        tabNavRow.addView(arrowBtn("›") { tabScroll.smoothScrollBy(dp(120), 0) })
        add(tabNavRow)

        // Thin divider under tabs
        add(View(this).apply {
            setBackgroundColor(Color.parseColor("#E2E8F0"))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
                .apply { bottomMargin = dp(14) }
        })

        // ---- Date filter card ----
        val filterCard = card()
        val datesRow = row()
        // Calendar icon
        val calIcon = TextView(this).apply {
            text = "📅"
            textSize = 20f
            setPadding(0, 0, dp(10), 0)
        }
        datesRow.addView(calIcon)
        val fromCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                .apply { marginEnd = dp(8) }
        }
        fromCol.addView(txt("From", 11f, "#64748B"))
        fromCol.addView(dateField(from) { from = it; load() })
        datesRow.addView(fromCol)
        val toCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        toCol.addView(txt("To", 11f, "#64748B"))
        toCol.addView(dateField(to) { to = it; load() })
        datesRow.addView(toCol)
        filterCard.addView(datesRow)

        // Download CSV button
        tvDownload = TextView(this).apply {
            text = "⬇  Download CSV"
            textSize = 15f
            setTypeface(null, android.graphics.Typeface.BOLD)
            setTextColor(Color.WHITE)
            gravity = Gravity.CENTER
            setPadding(dp(16), dp(14), dp(16), dp(14))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(10).toFloat()
                setColor(Color.parseColor("#2563EB"))
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { topMargin = dp(14) }
            setOnClickListener { downloadCsv() }
        }
        filterCard.addView(tvDownload)
        add(filterCard)

        // ---- Search bar ----
        val searchWrap = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { topMargin = dp(14); bottomMargin = dp(10) }
            setBackgroundResource(R.drawable.bg_field)
            setPadding(dp(12), 0, dp(12), 0)
        }
        val searchInput = EditText(this).apply {
            hint = "Search employee..."
            textSize = 14f
            setTextColor(Color.parseColor("#1E293B"))
            setHintTextColor(Color.parseColor("#94A3B8"))
            setPadding(dp(8), dp(10), dp(8), dp(10))
            background = null
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            addTextChangedListener(object : TextWatcher {
                override fun afterTextChanged(s: Editable?) {
                    searchQuery = s?.toString().orEmpty().trim()
                    render()
                }
                override fun beforeTextChanged(s: CharSequence?, st: Int, c: Int, a: Int) {}
                override fun onTextChanged(s: CharSequence?, st: Int, b: Int, c: Int) {}
            })
        }
        searchWrap.addView(TextView(this).apply { text = "🔍"; textSize = 15f })
        searchWrap.addView(searchInput)
        add(searchWrap)

        // ---- Results ----
        results = column()
        add(results)

        load()
    }

    /* ------------------------------------------------------------ tabs */

    private fun switchTab(index: Int, key: String) {
        kind = key
        styleAllTabs()
        load()
    }

    private fun styleAllTabs() {
        val activeIdx = reports.indexOfFirst { it.first == kind }
        tabViews.forEachIndexed { i, tv ->
            val sel = i == activeIdx
            tv.setTextColor(Color.parseColor(if (sel) "#2563EB" else "#64748B"))
            tv.setTypeface(null, if (sel) android.graphics.Typeface.BOLD else android.graphics.Typeface.NORMAL)
            tabInds[i].setBackgroundColor(if (sel) Color.parseColor("#2563EB") else Color.TRANSPARENT)
        }
    }

    /* ------------------------------------------------------------ load */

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
                updateDownloadLabel()
                render()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun updateDownloadLabel() {
        val count = if (kind == "summary") summary?.rows?.size ?: 0 else exceptions.size
        tvDownload.text = "⬇  Download CSV ($count)"
    }

    /* ------------------------------------------------------------ render */

    private fun render() {
        results.removeAllViews()
        if (kind == "summary") {
            val current = summary ?: return
            if (current.truncated == true) {
                results.addView(txt(
                    "The period has too many days. Use a shorter range.",
                    13f, "#92400E"
                ).apply {
                    setBackgroundColor(Color.parseColor("#FFFBEB"))
                    setPadding(dp(12), dp(10), dp(12), dp(10))
                })
            }
            val rows = (current.rows.orEmpty()).filter { r ->
                searchQuery.isEmpty() ||
                r.employeeName.orEmpty().contains(searchQuery, ignoreCase = true) ||
                r.employeeCode.orEmpty().contains(searchQuery, ignoreCase = true)
            }
            if (rows.isEmpty()) { results.addView(emptyState("No employees found.")); return }
            val tbl = summaryTable(rows, current)
            results.addView(HorizontalScrollView(this).apply {
                isHorizontalScrollBarEnabled = true
                isScrollbarFadingEnabled = false
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                addView(tbl)
            })
        } else {
            val rows = exceptions.filter { r ->
                searchQuery.isEmpty() ||
                r.employeeName.orEmpty().contains(searchQuery, ignoreCase = true) ||
                r.employeeCode.orEmpty().contains(searchQuery, ignoreCase = true)
            }
            if (rows.isEmpty()) { results.addView(emptyState("Nothing to show.")); return }
            rows.forEach { results.addView(exceptionCard(it)) }
        }
    }

    /* ------------------------------------------------------------ summary table */

    // Fixed column widths so text never wraps inside a cell.
    // Employee: 150dp, each data column: 72dp → total ~510dp → scrolls on narrow screens.
    private val EMP_COL_W  get() = dp(150)
    private val DATA_COL_W get() = dp(72)

    private fun summaryTable(rows: List<SummaryRowItem>, report: ReportSummary): LinearLayout {
        val cols = listOf(
            "Present"      to "#22C55E",
            "Late"         to "#EF4444",
            "Half day"     to "#F97316",
            "Short hours"  to "#EAB308",
            "Not approved" to "#A855F7",
        )
        val totalW = EMP_COL_W + DATA_COL_W * cols.size

        val table = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            minimumWidth = totalW
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(12).toFloat()
                setColor(Color.WHITE)
                setStroke(dp(1), Color.parseColor("#E2E8F0"))
            }
            layoutParams = LinearLayout.LayoutParams(totalW, ViewGroup.LayoutParams.WRAP_CONTENT)
        }

        // Header row
        val header = fixedRow(isHeader = true, totalW)
        header.addView(fixedCell("Employee", isHeader = true, widthPx = EMP_COL_W, alignStart = true))
        cols.forEach { (label, color) -> header.addView(dotColHeader(label, color)) }
        table.addView(header)

        // Data rows
        rows.forEach { r ->
            table.addView(View(this).apply {
                setBackgroundColor(Color.parseColor("#F1F5F9"))
                layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
            })
            val row = fixedRow(isHeader = false, totalW)
            val nameCell = LinearLayout(this).apply {
                orientation = LinearLayout.VERTICAL
                layoutParams = LinearLayout.LayoutParams(EMP_COL_W, ViewGroup.LayoutParams.WRAP_CONTENT)
                setPadding(dp(12), dp(10), dp(8), dp(10))
            }
            nameCell.addView(txt(r.employeeName.orEmpty(), 13f, "#1E293B", bold = true).apply {
                isSingleLine = false
            })
            nameCell.addView(txt(r.employeeCode.orEmpty(), 11f, "#64748B"))
            row.addView(nameCell)

            val present = r.days?.values?.sum() ?: 0
            val late    = r.lateDays ?: 0
            val halfDay = r.days?.get("HD") ?: 0
            val short   = if ((r.shortMinutes ?: 0) > 0) 1 else 0
            val pending = r.pending ?: 0
            listOf(present, late, halfDay, short, pending).forEach { n ->
                row.addView(fixedCell(n.toString(), isHeader = false, widthPx = DATA_COL_W))
            }
            table.addView(row)
        }

        table.addView(View(this).apply {
            setBackgroundColor(Color.parseColor("#F8FAFC"))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1))
        })
        table.addView(txt("Showing 1–${rows.size} of ${rows.size}", 12f, "#64748B").apply {
            setPadding(dp(12), dp(10), dp(12), dp(10))
        })

        return table
    }

    private fun fixedRow(isHeader: Boolean, widthPx: Int): LinearLayout = LinearLayout(this).apply {
        orientation = LinearLayout.HORIZONTAL
        layoutParams = LinearLayout.LayoutParams(widthPx, ViewGroup.LayoutParams.WRAP_CONTENT)
        if (isHeader) setBackgroundColor(Color.parseColor("#F8FAFC"))
    }

    private fun fixedCell(text: String, isHeader: Boolean, widthPx: Int, alignStart: Boolean = false): TextView =
        TextView(this).apply {
            this.text = text
            textSize = if (isHeader) 11f else 13f
            setTextColor(Color.parseColor(if (isHeader) "#64748B" else "#334155"))
            if (isHeader) setTypeface(null, android.graphics.Typeface.BOLD)
            gravity = if (alignStart) Gravity.START or Gravity.CENTER_VERTICAL else Gravity.CENTER
            setPadding(dp(if (alignStart) 12 else 4), dp(10), dp(4), dp(10))
            layoutParams = LinearLayout.LayoutParams(widthPx, ViewGroup.LayoutParams.WRAP_CONTENT)
        }

    private fun dotColHeader(label: String, colorHex: String): LinearLayout {
        val col = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(DATA_COL_W, ViewGroup.LayoutParams.WRAP_CONTENT)
            setPadding(dp(4), dp(8), dp(4), dp(8))
        }
        col.addView(View(this).apply {
            layoutParams = LinearLayout.LayoutParams(dp(8), dp(8)).apply {
                gravity = Gravity.CENTER_HORIZONTAL
                bottomMargin = dp(4)
            }
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(Color.parseColor(colorHex))
            }
        })
        col.addView(txt(label, 10f, "#64748B", bold = true).apply {
            gravity = Gravity.CENTER
            textAlignment = TextView.TEXT_ALIGNMENT_CENTER
            isSingleLine = false
            setTypeface(null, android.graphics.Typeface.BOLD)
        })
        return col
    }

    /* ------------------------------------------------------------ exception card */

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
        if ((r.overtimeMinutes ?: 0) > 0) extra += "OT ${minutesText(r.overtimeMinutes)}"
        if (r.requiredMinutes != null) extra += "Req ${minutesText(r.requiredMinutes)}"
        if (extra.isNotEmpty()) c.addView(txt(extra.joinToString("  ·  "), 12f, "#475569"))
        if (r.approved == false) c.addView(txt("Not approved yet", 12f, "#B45309"))
        return c
    }

    /* ------------------------------------------------------------ download */

    private fun downloadCsv() {
        toast("CSV download is not available on mobile. Use the web app.")
    }

    /* ------------------------------------------------------------ helpers */

    private fun checkOk(code: Int, ok: Boolean, what: String): Boolean {
        if (code == 401) { sessionExpired(); return false }
        if (!ok) { showError("Could not load the $what report: $code"); return false }
        return true
    }
}
