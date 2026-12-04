package com.emqube.hrms

import android.app.DatePickerDialog
import android.app.TimePickerDialog
import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.text.InputType
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.CheckBox
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.network.CompOffItem
import com.emqube.hrms.security.TokenStorage
import com.google.android.material.appbar.MaterialToolbar
import kotlinx.coroutines.launch
import org.json.JSONObject
import retrofit2.Response
import java.time.LocalDate
import java.time.ZoneId
import java.time.ZonedDateTime
import java.time.format.DateTimeFormatter
import java.util.Locale

/**
 * Shared screen for the attendance and leave pages: title bar with back, an error banner,
 * a scrolling column, and small helpers for cards, buttons and form fields.
 */
abstract class BaseScreenActivity : AppCompatActivity() {

    protected lateinit var toolbar: MaterialToolbar
    protected lateinit var content: LinearLayout
    private lateinit var tvError: TextView

    protected fun setupScreen(title: String) {
        setContentView(R.layout.activity_screen)
        toolbar = findViewById(R.id.toolbar)
        content = findViewById(R.id.content)
        tvError = findViewById(R.id.tvError)
        toolbar.title = title
        toolbar.setNavigationIcon(R.drawable.ic_arrow_back)
        toolbar.setNavigationOnClickListener { finish() }
    }

    /* ------------------------------------------------------------ session and messages */

    protected fun accessToken(): String? {
        val token = TokenStorage.getAccessToken(this)
        if (token.isNullOrEmpty()) {
            sessionExpired()
            return null
        }
        return token
    }

    protected fun sessionExpired() {
        TokenStorage.clear(this)
        toast("Please login again")
        startActivity(
            Intent(this, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK)
        )
        finish()
    }

    /** The server's own message when it sent one (envelope message.text), otherwise the status code. */
    protected fun apiError(response: Response<*>): String {
        val text = try {
            response.errorBody()?.string()
        } catch (e: Exception) {
            null
        }
        val message = try {
            JSONObject(text.orEmpty()).optJSONObject("message")?.optString("text")
        } catch (e: Exception) {
            null
        }
        return if (!message.isNullOrBlank()) message else "Request failed (${response.code()})"
    }

    protected fun showError(message: String) {
        tvError.text = message
        tvError.visibility = View.VISIBLE
    }

    protected fun hideError() {
        tvError.text = ""
        tvError.visibility = View.GONE
    }

    protected fun toast(message: String) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show()
    }

    /** Removes everything below the error banner, ready to draw the screen again. */
    protected fun clearContent() {
        while (content.childCount > 1) content.removeViewAt(1)
    }

    protected fun add(view: View) {
        content.addView(view)
    }

    /* ------------------------------------------------------------ layout helpers */

    protected fun dp(v: Int): Int = (v * resources.displayMetrics.density).toInt()

    protected fun card(): LinearLayout = LinearLayout(this).apply {
        orientation = LinearLayout.VERTICAL
        setBackgroundResource(R.drawable.bg_card)
        setPadding(dp(14), dp(12), dp(14), dp(12))
        layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            .apply { setMargins(0, 0, 0, dp(10)) }
    }

    protected fun row(): LinearLayout = LinearLayout(this).apply {
        orientation = LinearLayout.HORIZONTAL
        gravity = Gravity.CENTER_VERTICAL
        layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
    }

    protected fun column(): LinearLayout = LinearLayout(this).apply {
        orientation = LinearLayout.VERTICAL
        layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
    }

    protected fun txt(
        value: String?,
        size: Float = 14f,
        color: String = "#334155",
        bold: Boolean = false,
        mono: Boolean = false,
    ): TextView = TextView(this).apply {
        text = value.orEmpty()
        textSize = size
        setTextColor(Color.parseColor(color))
        if (bold) setTypeface(null, Typeface.BOLD)
        if (mono) typeface = Typeface.MONOSPACE
    }

    /** Takes the free space in a row, pushing what follows to the right. */
    protected fun TextView.grow(): TextView {
        layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        return this
    }

    protected fun spacer(heightDp: Int): View = View(this).apply {
        layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(heightDp))
    }

    protected fun pill(value: String, color: Int): TextView = TextView(this).apply {
        text = value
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

    /** A text link-style action, e.g. "Approve" or "Cancel". */
    protected fun action(label: String, color: String = "#2563EB", onClick: () -> Unit): TextView =
        txt(label, 13f, color, bold = true).apply {
            setPadding(dp(8), dp(6), dp(8), dp(6))
            setOnClickListener { onClick() }
        }

    /** A filled or outlined button. */
    protected fun button(label: String, color: String = "#2563EB", filled: Boolean = true, onClick: () -> Unit): TextView =
        txt(label, 14f, if (filled) "#FFFFFF" else color, bold = true).apply {
            gravity = Gravity.CENTER
            setPadding(dp(16), dp(10), dp(16), dp(10))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(8).toFloat()
                if (filled) {
                    setColor(Color.parseColor(color))
                } else {
                    setColor(Color.WHITE)
                    setStroke(dp(1), Color.parseColor(color))
                }
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { setMargins(0, 0, dp(8), 0) }
            setOnClickListener { onClick() }
        }

    /** Segmented-style tab used for filters: the selected one is filled. */
    protected fun tab(label: String, selected: Boolean, onClick: () -> Unit): TextView =
        txt(label, 13f, if (selected) "#FFFFFF" else "#334155", bold = selected).apply {
            setPadding(dp(12), dp(7), dp(12), dp(7))
            background = GradientDrawable().apply {
                shape = GradientDrawable.RECTANGLE
                cornerRadius = dp(20).toFloat()
                if (selected) {
                    setColor(Color.parseColor("#2563EB"))
                } else {
                    setColor(Color.WHITE)
                    setStroke(dp(1), Color.parseColor("#CBD5E1"))
                }
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { setMargins(0, 0, dp(8), dp(8)) }
            setOnClickListener { onClick() }
        }

    protected fun emptyState(message: String): TextView = txt(message, 14f, "#64748B").apply {
        gravity = Gravity.CENTER
        setPadding(0, dp(24), 0, dp(24))
    }

    /* ------------------------------------------------------------ form fields */

    protected fun fieldLabel(value: String): TextView = txt(value, 13f, "#334155", bold = true).apply {
        setPadding(0, dp(8), 0, 0)
    }

    private fun fieldBox(value: String): TextView = txt(value, 15f, "#0F172A").apply {
        setPadding(dp(12), dp(10), dp(12), dp(10))
        setBackgroundResource(R.drawable.bg_field)
        layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
            .apply { setMargins(0, dp(4), 0, dp(4)) }
    }

    protected fun input(hintText: String, initial: String = "", multiline: Boolean = false): EditText =
        EditText(this).apply {
            hint = hintText
            setText(initial)
            setBackgroundResource(R.drawable.bg_field)
            setPadding(dp(12), dp(10), dp(12), dp(10))
            if (multiline) {
                minLines = 2
                inputType = InputType.TYPE_CLASS_TEXT or InputType.TYPE_TEXT_FLAG_MULTI_LINE
                gravity = Gravity.TOP
            }
            layoutParams = LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                .apply { setMargins(0, dp(4), 0, dp(4)) }
        }

    /** A field that opens a list of choices. Calls onPick with the chosen value. */
    protected fun choiceField(initial: String, options: List<Pair<String, String>>, onPick: (String) -> Unit): TextView {
        val field = fieldBox(options.firstOrNull { it.first == initial }?.second ?: options.firstOrNull()?.second.orEmpty())
        field.setOnClickListener {
            AlertDialog.Builder(this)
                .setItems(options.map { it.second }.toTypedArray()) { _, which ->
                    field.text = options[which].second
                    onPick(options[which].first)
                }
                .show()
        }
        return field
    }

    /** A date field. Clicking opens the date picker. */
    protected fun dateField(initial: LocalDate, min: LocalDate? = null, max: LocalDate? = null, onPick: (LocalDate) -> Unit): TextView {
        var current = initial
        val field = fieldBox(current.toString())
        field.setOnClickListener {
            DatePickerDialog(
                this,
                { _, y, m, d ->
                    current = LocalDate.of(y, m + 1, d)
                    field.text = current.toString()
                    onPick(current)
                },
                current.year, current.monthValue - 1, current.dayOfMonth
            ).apply {
                min?.let { datePicker.minDate = it.atStartOfDay(ZoneId.systemDefault()).toInstant().toEpochMilli() }
                max?.let { datePicker.maxDate = it.atStartOfDay(ZoneId.systemDefault()).toInstant().toEpochMilli() }
            }.show()
        }
        return field
    }

    /** A time field (HH:mm). An empty value shows "Not set". */
    protected fun timeField(initial: String, onPick: (String) -> Unit): TextView {
        val field = fieldBox(initial.ifEmpty { "Not set" })
        field.setOnClickListener {
            val parts = field.text.toString().split(":")
            val hour = parts.getOrNull(0)?.toIntOrNull() ?: 9
            val minute = parts.getOrNull(1)?.toIntOrNull() ?: 0
            TimePickerDialog(
                this,
                { _, h, m ->
                    val value = String.format(Locale.US, "%02d:%02d", h, m)
                    field.text = value
                    onPick(value)
                },
                hour, minute, true
            ).show()
        }
        return field
    }

    protected fun checkBox(label: String, checked: Boolean, enabled: Boolean, onChange: (Boolean) -> Unit): CheckBox =
        CheckBox(this).apply {
            text = label
            isChecked = checked
            isEnabled = enabled
            setTextColor(Color.parseColor("#334155"))
            setOnCheckedChangeListener { _, value -> onChange(value) }
        }

    /** A dialog holding a scrolling column of form fields. Stays open when [onSubmit] returns false. */
    protected fun formDialog(title: String, positive: String, body: LinearLayout, onSubmit: () -> Boolean) {
        val scroll = android.widget.ScrollView(this).apply {
            addView(body.apply { setPadding(dp(20), dp(8), dp(20), dp(8)) })
        }
        val dialog = AlertDialog.Builder(this)
            .setTitle(title)
            .setView(scroll)
            .setNegativeButton("Cancel", null)
            .setPositiveButton(positive, null)
            .create()
        dialog.show()
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener {
            if (onSubmit()) dialog.dismiss()
        }
    }

    /** Lets the caller dismiss a dialog from inside an async call. */
    protected fun confirm(message: String, positive: String, onYes: () -> Unit) {
        AlertDialog.Builder(this)
            .setMessage(message)
            .setNegativeButton("Keep", null)
            .setPositiveButton(positive) { _, _ -> onYes() }
            .show()
    }

    /* ------------------------------------------------------------ data helpers */

    protected fun parseColor(hex: String?, fallback: String): Int =
        try {
            Color.parseColor(hex ?: fallback)
        } catch (e: Exception) {
            Color.parseColor(fallback)
        }

    protected fun parseDate(value: String?): LocalDate? =
        value?.let { runCatching { LocalDate.parse(it.take(10)) }.getOrNull() }

    protected fun formatDay(date: String?): String =
        parseDate(date)?.format(DAY_FORMAT) ?: date.orEmpty()

    protected fun minutesText(m: Int?): String {
        if (m == null) return "—"
        return "${m / 60}h ${(m % 60).toString().padStart(2, '0')}m"
    }

    /** A server timestamp shown as HH:mm in this phone's timezone, as the web does. */
    protected fun clockOf(iso: String?): String {
        if (iso.isNullOrBlank()) return "—"
        return try {
            ZonedDateTime.parse(iso).withZoneSameInstant(ZoneId.systemDefault()).format(TIME_FORMAT)
        } catch (e: Exception) {
            "—"
        }
    }

    /** Adds the comp off overview and its list: shared by My comp off and the team's comp off. */
    protected fun compOffSection(rows: List<CompOffItem>, team: Boolean, target: LinearLayout = content) {
        val usable = rows.filter { it.state == "ACTIVE" || it.state == "EXPIRING" }.sumOf { it.remaining ?: 0.0 }
        val expiring = rows.filter { it.state == "EXPIRING" }.sumOf { it.remaining ?: 0.0 }
        val lost = rows.filter { it.state == "EXPIRED" }.sumOf { it.lost ?: 0.0 }

        target.addView(txt("Available now: ${fmt(usable)} days   ·   Expiring within 7 days: ${fmt(expiring)} days   ·   Lost to expiry: ${fmt(lost)} days", 13f, "#334155", bold = true).apply {
            setPadding(0, 0, 0, dp(10))
        })
        if (rows.isEmpty()) {
            target.addView(emptyState("No comp off yet."))
            return
        }
        rows.forEach { r ->
            val c = card()
            val head = row()
            head.addView(txt(if (team) "${r.employeeName.orEmpty()} ${r.employeeCode.orEmpty()}" else formatDay(r.workedOn ?: r.creditedOn), 14f, "#1E293B", bold = true).grow())
            val (stateText, stateColor) = when (r.state) {
                "ACTIVE" -> "Active" to "#16A34A"
                "EXPIRING" -> "Expiring soon" to "#D97706"
                "USED" -> "Used" to "#64748B"
                else -> "Expired" to "#DC2626"
            }
            head.addView(pill(stateText, Color.parseColor(stateColor)))
            c.addView(head)
            if (team) c.addView(txt("Worked on ${formatDay(r.workedOn ?: r.creditedOn)}", 12f, "#64748B"))
            c.addView(txt("Earned ${fmt(r.quantity)}   ·   Used ${fmt(r.used)}   ·   Left ${fmt(r.remaining)}" + if ((r.lost ?: 0.0) > 0) "   ·   Lost ${fmt(r.lost)}" else "", 13f, "#334155", mono = false).apply {
                setPadding(0, dp(4), 0, 0)
            })
            c.addView(txt(expiryText(r), 12f, if (r.state == "EXPIRING") "#B45309" else "#64748B").apply { setPadding(0, dp(2), 0, 0) })
            target.addView(c)
        }
    }

    private fun expiryText(r: CompOffItem): String {
        if (r.expiresOn.isNullOrBlank()) return "Never expires"
        if (r.state == "EXPIRED") return "Expired ${formatDay(r.expiresOn)}"
        if (r.state == "USED") return "Would expire ${formatDay(r.expiresOn)}"
        val left = when (r.daysLeft) {
            0 -> "today"
            1 -> "tomorrow"
            else -> "in ${r.daysLeft} days"
        }
        return "${formatDay(r.expiresOn)} ($left)"
    }

    /** Days to at most 2 decimals, without trailing zeros. */
    protected fun fmt(n: Double?): String {
        if (n == null) return "0"
        val rounded = Math.round((n + 1e-9) * 100) / 100.0
        return if (rounded % 1.0 == 0.0) rounded.toLong().toString() else rounded.toString()
    }

    /** Whether the signed-in user is HR (user type 3 or 4), as the web decides it. */
    protected fun checkHr(onResult: (Boolean) -> Unit) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMe("Bearer $token")
                onResult(response.body()?.data?.userTypeId in listOf(3, 4))
            } catch (e: Exception) {
                onResult(false)
            }
        }
    }

    companion object {
        val DAY_FORMAT: DateTimeFormatter = DateTimeFormatter.ofPattern("EEE, d MMM", Locale.ENGLISH)
        val TIME_FORMAT: DateTimeFormatter = DateTimeFormatter.ofPattern("HH:mm", Locale.ENGLISH)
    }
}
