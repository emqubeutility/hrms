package com.emqube.hrms

import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.LinearLayout
import android.widget.TextView
import androidx.appcompat.app.AlertDialog
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.CompOffItem
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.Locale

/** The employee's comp off credits and how much is left (pages/leave/comp-off.tsx). */
class MyCompOffActivity : BaseScreenActivity() {

    private var allRows: List<CompOffItem> = emptyList()
    private var filterState: String? = null  // null = All

    private lateinit var listContainer: LinearLayout
    private lateinit var tvCount: TextView
    private lateinit var tvFilterBtn: TextView

    // Summary tiles
    private lateinit var tvAvailable: TextView
    private lateinit var tvExpiring: TextView
    private lateinit var tvExpiryDate: TextView
    private lateinit var tvUsed: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("My comp off")
        buildUI()
        load()
    }

    private fun buildUI() {
        // Subtitle
        add(txt(
            "View your comp off balance, requests and status. Comp off is the leave you earn for working on a weekend or a holiday.",
            14f, "#64748B"
        ).apply { setPadding(0, dp(4), 0, dp(16)) })

        // ---- Summary tiles row ----
        val tilesRow = row()

        // Tile 1: Available
        val availableTile = summaryTile(
            icon = "📅", label = "Available comp off",
            bgColor = "#F0F4FF", iconColor = "#6B7280"
        )
        tvAvailable = availableTile.second
        tilesRow.addView(availableTile.first.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply { marginEnd = dp(8) }
        })

        // Tile 2: Expiring soon (highlighted amber)
        val expiringTile = summaryTile(
            icon = "📅", label = null,
            bgColor = "#FFFBEB", iconColor = "#D97706", labelColor = "#D97706"
        )
        tvExpiring = expiringTile.second
        tvExpiryDate = TextView(this).apply {
            textSize = 11f
            setTextColor(Color.parseColor("#D97706"))
            gravity = Gravity.START
        }
        // Insert expiry date label above value in tile
        val expiringInner = expiringTile.first
        val expiresLabel = TextView(this).apply {
            text = "Expires soon"
            textSize = 12f
            setTextColor(Color.parseColor("#D97706"))
            android.graphics.Typeface.DEFAULT_BOLD.let { setTypeface(null, android.graphics.Typeface.BOLD) }
        }
        expiringInner.addView(expiresLabel, 1)   // after icon row
        expiringInner.addView(tvExpiryDate, 2)
        tilesRow.addView(expiringInner.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply { marginEnd = dp(8) }
        })

        // Tile 3: Used
        val usedTile = summaryTile(
            icon = "📅", label = "Used this year",
            bgColor = "#F5F3FF", iconColor = "#6B7280"
        )
        tvUsed = usedTile.second
        tilesRow.addView(usedTile.first.apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })

        add(tilesRow.apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { bottomMargin = dp(16) }
        })

        // ---- Filter row ----
        val filterRow = row().apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { bottomMargin = dp(12) }
        }
        tvFilterBtn = txt("All status  ▾", 14f, "#1E293B").apply {
            setPadding(dp(14), dp(10), dp(14), dp(10))
            setBackgroundResource(R.drawable.bg_field)
            setOnClickListener { pickFilter() }
        }
        filterRow.addView(tvFilterBtn.apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        })
        tvCount = txt("Showing 0 requests", 13f, "#64748B").apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).also { it.marginStart = dp(12) }
            gravity = Gravity.END or Gravity.CENTER_VERTICAL
        }
        filterRow.addView(tvCount)
        add(filterRow)

        // ---- List container ----
        listContainer = column()
        add(listContainer)
    }

    /** Returns (card, daysTextView) */
    private fun summaryTile(icon: String, label: String?, bgColor: String, iconColor: String, labelColor: String = "#334155"): Pair<LinearLayout, TextView> {
        val tile = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(10), dp(12), dp(10), dp(12))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(10).toFloat()
                setColor(Color.parseColor(bgColor))
            }
        }
        val iconRow = row()
        iconRow.addView(txt(icon, 16f, iconColor).apply {
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT).apply { marginEnd = dp(4) }
        })
        if (label != null) {
            iconRow.addView(txt(label, 11f, labelColor))
        }
        tile.addView(iconRow)

        val daysView = txt("0 days", 16f, "#1E293B").apply {
            setTypeface(null, android.graphics.Typeface.BOLD)
            setPadding(0, dp(4), 0, 0)
        }
        tile.addView(daysView)
        return tile to daysView
    }

    /* ------------------------------------------------------------ data */

    private fun load() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getCompOff("Bearer $token", "me")
                if (response.code() == 401) { sessionExpired(); return@launch }
                if (!response.isSuccessful) { showError(apiError(response)); return@launch }
                hideError()
                allRows = response.body()?.data.orEmpty()
                updateSummaryTiles()
                applyFilter()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun updateSummaryTiles() {
        val available = allRows.filter { it.state == "ACTIVE" || it.state == "EXPIRING" }.sumOf { it.remaining ?: 0.0 }
        val expiring = allRows.filter { it.state == "EXPIRING" }.sumOf { it.remaining ?: 0.0 }
        val used = allRows.sumOf { it.used ?: 0.0 }

        tvAvailable.text = "${fmt(available)} days"
        tvExpiring.text = "${fmt(expiring)} days"
        tvUsed.text = "${fmt(used)} days"

        // Find earliest expiry date among EXPIRING rows
        val soonestExpiry = allRows.filter { it.state == "EXPIRING" && !it.expiresOn.isNullOrBlank() }
            .mapNotNull { it.expiresOn }
            .minOrNull()
        tvExpiryDate.text = if (soonestExpiry != null) "(By ${shortDate(soonestExpiry)})" else ""
    }

    private fun applyFilter() {
        val filtered = if (filterState == null) allRows
        else allRows.filter { it.state == filterState }
        tvCount.text = "Showing ${filtered.size} requests"
        renderList(filtered)
    }

    private fun renderList(rows: List<CompOffItem>) {
        listContainer.removeAllViews()

        if (rows.isEmpty()) {
            listContainer.addView(emptyCard())
            return
        }

        rows.forEach { r ->
            listContainer.addView(compOffCard(r))
        }
    }

    private fun emptyCard(): LinearLayout {
        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(24), dp(40), dp(24), dp(40))
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
        }
        card.addView(txt("📅", 56f, "#94A3B8").apply { gravity = Gravity.CENTER })
        card.addView(txt("No comp off requests yet", 17f, "#1E293B", bold = true).apply {
            gravity = Gravity.CENTER
            setPadding(0, dp(16), 0, dp(8))
        })
        card.addView(txt(
            "You don't have any comp off requests.\nYour requests will appear here once you apply.",
            14f, "#64748B"
        ).apply {
            gravity = Gravity.CENTER
            textAlignment = TextView.TEXT_ALIGNMENT_CENTER
            setPadding(0, 0, 0, dp(24))
        })
        return card
    }

    private fun compOffCard(r: CompOffItem): LinearLayout {
        val c = card()

        // Header row: date + state pill
        val head = row()
        head.addView(txt(shortDate(r.workedOn ?: r.creditedOn), 14f, "#1E293B", bold = true).apply {
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        val (stateText, stateColor) = stateLabel(r.state)
        head.addView(statePill(stateText, stateColor))
        c.addView(head)

        // Earned / Used / Left row
        c.addView(txt(
            "Earned ${fmt(r.quantity)}   ·   Used ${fmt(r.used)}   ·   Left ${fmt(r.remaining)}" +
                if ((r.lost ?: 0.0) > 0) "   ·   Lost ${fmt(r.lost)}" else "",
            13f, "#334155"
        ).apply { setPadding(0, dp(6), 0, 0) })

        // Expiry line
        c.addView(txt(expiryText(r), 12f, if (r.state == "EXPIRING") "#B45309" else "#64748B")
            .apply { setPadding(0, dp(2), 0, 0) })

        return c
    }

    /* ------------------------------------------------------------ filter picker */

    private fun pickFilter() {
        val options = listOf(
            null to "All status",
            "ACTIVE" to "Active",
            "EXPIRING" to "Expiring soon",
            "USED" to "Used",
            "EXPIRED" to "Expired"
        )
        AlertDialog.Builder(this)
            .setItems(options.map { it.second }.toTypedArray()) { _, which ->
                filterState = options[which].first
                tvFilterBtn.text = "${options[which].second}  ▾"
                applyFilter()
            }.show()
    }

    /* ------------------------------------------------------------ helpers */

    private fun stateLabel(state: String?): Pair<String, String> = when (state) {
        "ACTIVE"   -> "Active" to "#16A34A"
        "EXPIRING" -> "Expiring soon" to "#D97706"
        "USED"     -> "Used" to "#64748B"
        else       -> "Expired" to "#DC2626"
    }

    private fun statePill(text: String, colorHex: String): TextView = TextView(this).apply {
        this.text = text
        textSize = 12f
        setTypeface(null, android.graphics.Typeface.BOLD)
        setTextColor(Color.parseColor(colorHex))
        setPadding(dp(10), dp(3), dp(10), dp(3))
        background = GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = dp(20).toFloat()
            setColor(lighten(Color.parseColor(colorHex)))
        }
    }

    private fun lighten(color: Int): Int =
        Color.argb(30, Color.red(color), Color.green(color), Color.blue(color))

    private fun expiryText(r: CompOffItem): String {
        if (r.expiresOn.isNullOrBlank()) return "Never expires"
        if (r.state == "EXPIRED") return "Expired ${shortDate(r.expiresOn)}"
        if (r.state == "USED") return "Would expire ${shortDate(r.expiresOn)}"
        val left = when (r.daysLeft) {
            0 -> "today"
            1 -> "tomorrow"
            else -> "in ${r.daysLeft} days"
        }
        return "Expires ${shortDate(r.expiresOn)} ($left)"
    }

    private fun shortDate(date: String?): String {
        val d = parseDate(date) ?: return date.orEmpty()
        return d.format(DateTimeFormatter.ofPattern("MMM d, yyyy", Locale.ENGLISH))
    }

}
