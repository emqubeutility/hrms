package com.emqube.hrms

import android.app.DatePickerDialog
import android.app.TimePickerDialog
import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.view.Gravity
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.AttendanceRowItem
import com.emqube.hrms.network.RegularizationRequest
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.security.TokenStorage
import com.google.android.material.appbar.MaterialToolbar
import kotlinx.coroutines.launch
import java.time.LocalDate
import java.time.YearMonth
import java.time.format.DateTimeFormatter
import java.util.Locale

/**
 * The signed-in employee's own attendance by month, with correction requests.
 * Mirrors the web page pages/attendance/my.tsx.
 */
class MyAttendanceActivity : AppCompatActivity() {

    private var month: YearMonth = YearMonth.now()

    private lateinit var toolbar: MaterialToolbar
    private lateinit var tvError: TextView
    private lateinit var tvMonth: TextView
    private lateinit var rowsContainer: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_my_attendance)

        toolbar = findViewById(R.id.toolbar)
        tvError = findViewById(R.id.tvError)
        tvMonth = findViewById(R.id.tvMonth)
        rowsContainer = findViewById(R.id.rowsContainer)

        toolbar.setNavigationIcon(R.drawable.ic_arrow_back)
        toolbar.setNavigationOnClickListener { finish() }
        toolbar.setOnMenuItemClickListener { item ->
            if (item.itemId == R.id.action_corrections) {
                startActivity(Intent(this, MyCorrectionRequestsActivity::class.java))
                true
            } else false
        }

        findViewById<View>(R.id.btnMonthPicker).setOnClickListener { pickMonth() }
        findViewById<TextView>(R.id.btnPrevMonth).setOnClickListener {
            month = month.minusMonths(1)
            loadRecords()
        }
        findViewById<TextView>(R.id.btnNextMonth).setOnClickListener {
            month = month.plusMonths(1)
            loadRecords()
        }
        findViewById<TextView>(R.id.btnViewReports).setOnClickListener {
            startActivity(Intent(this, AttendanceReportsActivity::class.java))
        }

        loadRecords()
    }

    /* ------------------------------------------------------------ session */

    private fun accessToken(): String? {
        val token = TokenStorage.getAccessToken(this)
        if (token.isNullOrEmpty()) {
            sessionExpired()
            return null
        }
        return token
    }

    private fun sessionExpired() {
        TokenStorage.clear(this)
        toast("Please login again")
        startActivity(
            Intent(this, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK)
        )
        finish()
    }

    /* ------------------------------------------------------------ records */

    private fun loadRecords() {
        val token = accessToken() ?: return
        tvMonth.text = month.atDay(1).format(MONTH_FORMAT)
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMyAttendance(
                    "Bearer $token",
                    month.atDay(1).toString(),
                    month.atEndOfMonth().toString()
                )
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError(serverMessage(response) ?: "Could not load your attendance: ${response.code()}")
                    return@launch
                }
                hideError()
                renderRecords(response.body()?.data.orEmpty())
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun renderRecords(rows: List<AttendanceRowItem>) {
        rowsContainer.removeAllViews()

        if (rows.isEmpty()) {
            rowsContainer.addView(TextView(this).apply {
                text = "No attendance this month."
                setTextColor(Color.parseColor("#64748B"))
                gravity = Gravity.CENTER
                setPadding(0, dp(24), 0, dp(8))
            })
            return
        }

        rows.forEachIndexed { index, row ->
            rowsContainer.addView(buildDayCard(row, index + 1))
        }
    }

    /**
     * Builds one card per attendance day matching the screenshot layout:
     * [Date + Day#] [Status badge] [IN/OUT + TOTAL/BREAK] [Request correction >]
     */
    private fun buildDayCard(row: AttendanceRowItem, dayNumber: Int): View {
        val card = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(12).toFloat()
                setColor(Color.WHITE)
            }
            elevation = dp(1).toFloat()
            setPadding(dp(14), dp(14), dp(14), dp(14))
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { setMargins(0, 0, 0, dp(10)) }
        }

        // --- Left: date + day number + status badge (stacked) ---
        val statusName = row.statusName.orEmpty()
        val statusColor = parseColor(row.statusColor, "#D97706")

        val badge = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(20).toFloat()
                setColor(lighten(statusColor))
            }
            setPadding(dp(7), dp(3), dp(9), dp(3))
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { topMargin = dp(5) }
        }
        badge.addView(View(this).apply {
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(statusColor)
            }
            layoutParams = LinearLayout.LayoutParams(dp(7), dp(7)).apply {
                setMargins(0, 0, dp(4), 0)
            }
        })
        badge.addView(TextView(this).apply {
            text = statusName
            setTextColor(darken(statusColor))
            textSize = 11f
            setTypeface(null, Typeface.BOLD)
        })

        val dateCol = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(dp(100), LinearLayout.LayoutParams.WRAP_CONTENT)
        }
        dateCol.addView(TextView(this).apply {
            text = formatDay(row.date)
            setTextColor(Color.parseColor("#1E293B"))
            textSize = 13f
            setTypeface(null, Typeface.BOLD)
        })
        dateCol.addView(TextView(this).apply {
            text = "Day: %02d".format(dayNumber)
            setTextColor(Color.parseColor("#64748B"))
            textSize = 12f
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { topMargin = dp(2) }
        })
        dateCol.addView(badge)
        card.addView(dateCol)

        // Thin vertical divider
        card.addView(View(this).apply {
            setBackgroundColor(Color.parseColor("#E2E8F0"))
            layoutParams = LinearLayout.LayoutParams(dp(1), dp(56)).apply {
                setMargins(dp(10), 0, dp(10), 0)
            }
        })

        // --- Centre: IN/OUT + TOTAL/BREAK grid ---
        val grid = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f).apply {
                setMargins(dp(10), 0, dp(8), 0)
            }
        }

        val topRow = LinearLayout(this).apply { orientation = LinearLayout.HORIZONTAL }
        topRow.addView(timeCell("IN", to12h(row.inLocal), weight = 1f))
        topRow.addView(timeCell("OUT", to12h(row.outLocal), weight = 1f))

        val bottomRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { topMargin = dp(6) }
        }
        bottomRow.addView(timeCell("TOTAL", minutesText(row.workedMinutes), weight = 1f))
        bottomRow.addView(timeCell("BREAK", "—", weight = 1f))

        grid.addView(topRow)
        grid.addView(bottomRow)
        card.addView(grid)

        // --- Right: Request correction link ---
        card.addView(TextView(this).apply {
            text = "Request\ncorrection ›"
            setTextColor(Color.parseColor("#2563EB"))
            textSize = 12f
            gravity = Gravity.CENTER
            setOnClickListener {
                showRequestDialog(parseDate(row.date) ?: LocalDate.now(), row.inLocal, row.outLocal)
            }
        })

        return card
    }

    /** Small label + value pair used in the IN/OUT/TOTAL/BREAK grid. */
    private fun timeCell(label: String, value: String, weight: Float): LinearLayout =
        LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, weight)
            addView(TextView(this@MyAttendanceActivity).apply {
                text = label
                setTextColor(Color.parseColor("#94A3B8"))
                textSize = 10f
                letterSpacing = 0.08f
            })
            addView(TextView(this@MyAttendanceActivity).apply {
                text = value
                setTextColor(Color.parseColor("#1E293B"))
                textSize = 13f
                setTypeface(null, Typeface.BOLD)
                layoutParams = LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply { topMargin = dp(1) }
            })
        }

    /* ------------------------------------------------------------ month picker */

    private fun pickMonth() {
        val years = (2020..2030).toList()
        val months = (1..12).map { YearMonth.of(2000, it).format(DateTimeFormatter.ofPattern("MMMM", Locale.ENGLISH)) }
        val yearIdx = years.indexOf(month.year).takeIf { it >= 0 } ?: 0
        val monthIdx = month.monthValue - 1

        val view = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(24), dp(16), dp(24), dp(8))
        }
        val picker = android.widget.DatePicker(this)
        picker.init(month.year, month.monthValue - 1, 1, null)

        DatePickerDialog(
            this,
            { _, year, m, _ ->
                month = YearMonth.of(year, m + 1)
                loadRecords()
            },
            month.year, month.monthValue - 1, 1
        ).show()
    }

    /* ------------------------------------------------------------ correction request dialog */

    private fun showRequestDialog(day: LocalDate, inTime: String?, outTime: String?) {
        val view = LayoutInflater.from(this).inflate(R.layout.dialog_correction_request, null)
        val etDate = view.findViewById<EditText>(R.id.etDate)
        val etIn = view.findViewById<EditText>(R.id.etIn)
        val etOut = view.findViewById<EditText>(R.id.etOut)
        val etReason = view.findViewById<EditText>(R.id.etReason)

        etDate.setText(day.toString())
        etIn.setText(inTime.orEmpty())
        etOut.setText(outTime.orEmpty())

        etDate.setOnClickListener {
            val current = parseDate(etDate.text.toString()) ?: LocalDate.now()
            DatePickerDialog(
                this,
                { _, y, m, d -> etDate.setText(LocalDate.of(y, m + 1, d).toString()) },
                current.year, current.monthValue - 1, current.dayOfMonth
            ).apply { datePicker.maxDate = System.currentTimeMillis() }.show()
        }
        etIn.setOnClickListener { pickTime(etIn) }
        etOut.setOnClickListener { pickTime(etOut) }

        val dialog = AlertDialog.Builder(this)
            .setTitle("Request a correction")
            .setView(view)
            .setNegativeButton("Cancel", null)
            .setPositiveButton("Send request", null)
            .create()
        dialog.show()

        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener {
            val reason = etReason.text.toString().trim()
            val inT = etIn.text.toString().trim()
            val outT = etOut.text.toString().trim()
            when {
                reason.isEmpty() -> toast("Tell your manager why the day needs correcting")
                inT.isEmpty() && outT.isEmpty() -> toast("Give the IN time, the OUT time, or both")
                else -> sendCorrection(
                    dialog,
                    RegularizationRequest(
                        date = etDate.text.toString(),
                        inTime = inT.takeIf { it.isNotEmpty() },
                        outTime = outT.takeIf { it.isNotEmpty() },
                        reason = reason
                    )
                )
            }
        }
    }

    private fun pickTime(target: EditText) {
        val parts = target.text.toString().split(":")
        val hour = parts.getOrNull(0)?.toIntOrNull() ?: 9
        val minute = parts.getOrNull(1)?.toIntOrNull() ?: 0
        TimePickerDialog(
            this,
            { _, h, m -> target.setText(String.format(Locale.US, "%02d:%02d", h, m)) },
            hour, minute, true
        ).show()
    }

    private fun sendCorrection(dialog: AlertDialog, body: RegularizationRequest) {
        val token = accessToken() ?: return
        // This dialog stays open while the request is sent, so the wait shows on its own button.
        val sendButton = dialog.getButton(AlertDialog.BUTTON_POSITIVE)
        fun waiting(on: Boolean) {
            sendButton.isEnabled = !on
            sendButton.text = if (on) "Sending…" else "Send request"
        }
        waiting(true)
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.requestCorrection("Bearer $token", body)
                if (response.code() == 401) { waiting(false); sessionExpired(); return@launch }
                if (response.isSuccessful) {
                    dialog.dismiss()
                    toast("Request sent")
                    loadRecords()
                } else {
                    waiting(false)
                    toast(serverMessage(response) ?: "Could not send the request: ${response.code()}")
                }
            } catch (e: Exception) {
                waiting(false)
                toast("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ helpers */

    private fun serverMessage(response: retrofit2.Response<*>): String? = try {
        org.json.JSONObject(response.errorBody()?.string().orEmpty())
            .optJSONObject("message")
            ?.optString("text")
            ?.takeIf { it.isNotBlank() }
    } catch (e: Exception) { null }

    private fun showError(message: String) {
        tvError.text = message
        tvError.visibility = View.VISIBLE
    }

    private fun hideError() {
        tvError.text = ""
        tvError.visibility = View.GONE
    }

    private fun toast(message: String) = Toast.makeText(this, message, Toast.LENGTH_LONG).show()

    private fun parseDate(value: String?): LocalDate? =
        value?.let { runCatching { LocalDate.parse(it.take(10)) }.getOrNull() }

    private fun formatDay(date: String?): String =
        parseDate(date)?.format(DAY_FORMAT) ?: date.orEmpty()

    /** Converts "HH:mm" or "HH:mm:ss" to "h:mm a" (e.g. "09:05" → "9:05 AM"). */
    private fun to12h(time: String?): String {
        if (time.isNullOrBlank()) return "—"
        return try {
            val parts = time.trim().split(":")
            var h = parts[0].toInt()
            val m = parts.getOrNull(1)?.toInt() ?: 0
            val ampm = if (h < 12) "AM" else "PM"
            if (h == 0) h = 12 else if (h > 12) h -= 12
            "%d:%02d %s".format(h, m, ampm)
        } catch (e: Exception) { time }
    }

    private fun minutesText(minutes: Int?): String {
        if (minutes == null) return "—"
        val h = minutes / 60
        val m = minutes % 60
        return "%dh %02dm".format(h, m)
    }

    private fun parseColor(hex: String?, fallback: String): Int =
        try { Color.parseColor(hex ?: fallback) } catch (e: Exception) { Color.parseColor(fallback) }

    /** Returns a very light tint of the colour for the badge background. */
    private fun lighten(color: Int): Int {
        val r = Color.red(color)
        val g = Color.green(color)
        val b = Color.blue(color)
        return Color.argb(30, r, g, b)
    }

    /** Returns a darker shade of the colour for the badge text. */
    private fun darken(color: Int): Int {
        val r = (Color.red(color) * 0.6f).toInt().coerceIn(0, 255)
        val g = (Color.green(color) * 0.6f).toInt().coerceIn(0, 255)
        val b = (Color.blue(color) * 0.6f).toInt().coerceIn(0, 255)
        return Color.rgb(r, g, b)
    }

    private fun dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()

    companion object {
        private val MONTH_FORMAT = DateTimeFormatter.ofPattern("MMM yyyy", Locale.ENGLISH)
        private val DAY_FORMAT = DateTimeFormatter.ofPattern("EEE, MMM dd", Locale.ENGLISH)
    }
}
