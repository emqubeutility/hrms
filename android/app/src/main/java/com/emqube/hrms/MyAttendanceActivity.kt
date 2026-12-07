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
import android.widget.HorizontalScrollView
import android.widget.LinearLayout
import android.widget.TableLayout
import android.widget.TableRow
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.AttendanceRowItem
import com.emqube.hrms.network.RegularizationItem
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
    private lateinit var summaryRow: LinearLayout
    private lateinit var rowsContainer: LinearLayout
    private lateinit var fixesContainer: LinearLayout
    private lateinit var tvNoFixes: TextView

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_my_attendance)

        toolbar = findViewById(R.id.toolbar)
        tvError = findViewById(R.id.tvError)
        tvMonth = findViewById(R.id.tvMonth)
        summaryRow = findViewById(R.id.summaryRow)
        rowsContainer = findViewById(R.id.rowsContainer)
        fixesContainer = findViewById(R.id.fixesContainer)
        tvNoFixes = findViewById(R.id.tvNoFixes)

        toolbar.setNavigationIcon(R.drawable.ic_arrow_back)
        toolbar.setNavigationOnClickListener { finish() }

        findViewById<TextView>(R.id.btnPrevMonth).setOnClickListener {
            month = month.minusMonths(1)
            loadRecords()
        }
        findViewById<TextView>(R.id.btnNextMonth).setOnClickListener {
            month = month.plusMonths(1)
            loadRecords()
        }
        findViewById<TextView>(R.id.btnNewRequest).setOnClickListener {
            showRequestDialog(LocalDate.now(), null, null)
        }

        loadRecords()
        loadCorrections()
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
        summaryRow.removeAllViews()
        rowsContainer.removeAllViews()

        // One chip per status with its count, as in the web summary.
        rows.groupBy { it.statusCode.orEmpty() }.values.forEach { group ->
            val first = group.first()
            summaryRow.addView(TextView(this).apply {
                text = "${first.statusName.orEmpty()}  ${group.size}"
                setTextColor(parseColor(first.statusColor, "#334155"))
                setTypeface(null, Typeface.BOLD)
                textSize = 13f
                setBackgroundResource(R.drawable.bg_card)
                setPadding(dp(12), dp(6), dp(12), dp(6))
                layoutParams = LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT
                ).apply { setMargins(0, 0, dp(8), 0) }
            })
        }

        if (rows.isEmpty()) {
            rowsContainer.addView(TextView(this).apply {
                text = "No attendance this month."
                setTextColor(Color.parseColor("#64748B"))
                gravity = Gravity.CENTER
                setPadding(0, dp(24), 0, dp(8))
            })
            return
        }

        // Same columns as the web table; the scroll view lets narrow phones scroll sideways.
        rowsContainer.addView(HorizontalScrollView(this).apply {
            isHorizontalScrollBarEnabled = false
            addView(attendanceTable(rows))
        })
        rowsContainer.addView(TextView(this).apply {
            text = "Tap a day to request a correction."
            setTextColor(Color.parseColor("#64748B"))
            textSize = 12f
            setPadding(0, dp(8), 0, 0)
        })
    }

    private fun attendanceTable(rows: List<AttendanceRowItem>): TableLayout {
        val table = TableLayout(this).apply {
            setBackgroundResource(R.drawable.bg_card)
            setPadding(dp(4), dp(4), dp(4), dp(4))
        }
        table.addView(tableRow(
            cells = listOf("Date", "Status", "In", "Out", "Late", "Worked", "Remarks"),
            header = true,
            statusColor = null,
            onClick = null
        ))
        rows.forEach { row ->
            table.addView(tableRow(
                cells = listOf(
                    formatDay(row.date),
                    statusText(row),
                    row.inLocal ?: "—",
                    row.outLocal ?: "—",
                    (row.lateMinutes ?: 0).takeIf { it > 0 }?.let { "$it min" } ?: "—",
                    minutesText(row.workedMinutes),
                    row.remarks.orEmpty()
                ),
                header = false,
                statusColor = parseColor(row.statusColor, "#334155"),
                onClick = { showRequestDialog(parseDate(row.date) ?: LocalDate.now(), row.inLocal, row.outLocal) }
            ))
        }
        return table
    }

    private fun tableRow(
        cells: List<String>,
        header: Boolean,
        statusColor: Int?,
        onClick: (() -> Unit)?
    ): TableRow = TableRow(this).apply {
        setPadding(dp(4), dp(10), dp(4), dp(10))
        if (header) setBackgroundColor(Color.parseColor("#F1F5F9"))
        if (onClick != null) setOnClickListener { onClick() }
        cells.forEachIndexed { index, text ->
            addView(TextView(this@MyAttendanceActivity).apply {
                this.text = text
                textSize = if (header) 12f else 13f
                setTypeface(null, if (header) Typeface.BOLD else Typeface.NORMAL)
                setTextColor(
                    when {
                        header -> Color.parseColor("#475569")
                        index == 1 && statusColor != null -> statusColor
                        else -> Color.parseColor("#1E293B")
                    }
                )
                setPadding(dp(8), 0, dp(8), 0)
                minWidth = dp(if (index == 6) 120 else 56)
                maxWidth = dp(if (index == 6) 180 else 140)
            })
        }
    }

    private fun statusText(row: AttendanceRowItem): String {
        val name = row.statusName.orEmpty()
        return if (row.approved == false) "$name · Pending" else name
    }

    /* ------------------------------------------------------------ correction requests */

    private fun loadCorrections() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMyCorrections("Bearer $token")
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                renderCorrections(response.body()?.data.orEmpty())
            } catch (e: Exception) {
                // The list stays as it was if this call fails.
            }
        }
    }

    private fun renderCorrections(items: List<RegularizationItem>) {
        fixesContainer.removeAllViews()
        tvNoFixes.visibility = if (items.isEmpty()) View.VISIBLE else View.GONE
        items.forEach { fixesContainer.addView(correctionRow(it)) }
    }

    private fun correctionRow(item: RegularizationItem): View {
        val status = item.status.orEmpty()
        val box = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(0, dp(8), 0, dp(8))
        }

        val header = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        header.addView(TextView(this).apply {
            text = item.date.orEmpty()
            setTextColor(Color.parseColor("#1E293B"))
            typeface = Typeface.MONOSPACE
            textSize = 13f
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        })
        header.addView(pill(
            text = status.lowercase().replaceFirstChar { it.uppercase() },
            color = when (status) {
                "APPROVED" -> GREEN
                "PENDING" -> AMBER
                else -> GREY
            }
        ))
        box.addView(header)

        box.addView(TextView(this).apply {
            text = "In ${item.requestedIn ?: "—"}   Out ${item.requestedOut ?: "—"}"
            setTextColor(Color.parseColor("#334155"))
            typeface = Typeface.MONOSPACE
            textSize = 13f
            setPadding(0, dp(4), 0, 0)
        })
        box.addView(TextView(this).apply {
            text = item.reason.orEmpty()
            setTextColor(Color.parseColor("#64748B"))
            textSize = 13f
            setPadding(0, dp(2), 0, 0)
        })
        if (!item.decisionNote.isNullOrBlank()) {
            box.addView(TextView(this).apply {
                text = item.decisionNote
                setTextColor(Color.parseColor("#64748B"))
                textSize = 12f
                setPadding(0, dp(2), 0, 0)
            })
        }
        if (status == "PENDING") {
            box.addView(TextView(this).apply {
                text = "Cancel"
                setTextColor(RED)
                setTypeface(null, Typeface.BOLD)
                textSize = 13f
                setPadding(0, dp(6), 0, 0)
                setOnClickListener { cancelCorrection(item.id) }
            })
        }
        return box
    }

    private fun cancelCorrection(id: Int) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.cancelCorrection("Bearer $token", id)
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (response.isSuccessful) {
                    loadCorrections()
                } else {
                    showError(serverMessage(response) ?: "Could not cancel the request: ${response.code()}")
                }
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /** Same form and checks as the web page: a reason, and at least one of IN or OUT. */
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
            ).apply {
                datePicker.maxDate = System.currentTimeMillis()
            }.show()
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

        // Set after show() so a failed check keeps the form open.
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
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.requestCorrection("Bearer $token", body)
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (response.isSuccessful) {
                    dialog.dismiss()
                    toast("Request sent")
                    loadCorrections()
                } else {
                    toast(serverMessage(response) ?: "Could not send the request: ${response.code()}")
                }
            } catch (e: Exception) {
                toast("Error: ${e.message}")
            }
        }
    }

    /* ------------------------------------------------------------ helpers */

    /** Reads the `message.text` the API sends with an error (e.g. the 403 "not linked to an employee"). */
    private fun serverMessage(response: retrofit2.Response<*>): String? = try {
        org.json.JSONObject(response.errorBody()?.string().orEmpty())
            .optJSONObject("message")
            ?.optString("text")
            ?.takeIf { it.isNotBlank() }
    } catch (e: Exception) {
        null
    }

    private fun showError(message: String) {
        tvError.text = message
        tvError.visibility = View.VISIBLE
    }

    private fun hideError() {
        tvError.text = ""
        tvError.visibility = View.GONE
    }

    private fun toast(message: String) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show()
    }

    private fun parseDate(value: String?): LocalDate? =
        value?.let { runCatching { LocalDate.parse(it.take(10)) }.getOrNull() }

    private fun formatDay(date: String?): String =
        parseDate(date)?.format(DAY_FORMAT) ?: date.orEmpty()

    private fun minutesText(minutes: Int?): String {
        if (minutes == null) return "—"
        return "${minutes / 60}h ${(minutes % 60).toString().padStart(2, '0')}m"
    }

    private fun pill(text: String, color: Int): TextView = TextView(this).apply {
        this.text = text
        setTextColor(Color.WHITE)
        setTypeface(null, Typeface.BOLD)
        textSize = 12f
        setPadding(dp(10), dp(3), dp(10), dp(3))
        background = GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = dp(20).toFloat()
            setColor(color)
        }
    }

    private fun parseColor(hex: String?, fallback: String): Int =
        try {
            Color.parseColor(hex ?: fallback)
        } catch (e: Exception) {
            Color.parseColor(fallback)
        }

    private fun dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()

    companion object {
        private val MONTH_FORMAT = DateTimeFormatter.ofPattern("MMMM yyyy", Locale.ENGLISH)
        private val DAY_FORMAT = DateTimeFormatter.ofPattern("EEE, d MMM", Locale.ENGLISH)
        private val GREEN = Color.parseColor("#16A34A")
        private val AMBER = Color.parseColor("#D97706")
        private val RED = Color.parseColor("#DC2626")
        private val GREY = Color.parseColor("#64748B")
    }
}
