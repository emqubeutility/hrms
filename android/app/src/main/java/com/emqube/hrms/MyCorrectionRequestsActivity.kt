package com.emqube.hrms

import android.graphics.Color
import android.os.Bundle
import android.widget.LinearLayout
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.RegularizationItem
import com.emqube.hrms.network.RegularizationRequest
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch
import java.time.LocalDate

/**
 * The signed-in employee's own correction requests: send a new one, and cancel one that is still pending.
 * Mirrors the "My correction requests" section of pages/attendance/my.tsx.
 */
class MyCorrectionRequestsActivity : BaseScreenActivity() {

    private var items: List<RegularizationItem> = emptyList()

    private lateinit var header: LinearLayout
    private lateinit var list: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("My correction requests")

        header = column()
        add(header)
        list = column()
        add(list)

        header.addView(button("+ New request") { newRequest() })
        header.addView(spacer(12))

        load()
    }

    private fun load() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMyCorrections("Bearer $token")
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError(apiError(response))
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
        list.removeAllViews()
        if (items.isEmpty()) {
            list.addView(emptyState("No requests yet. Forgot to punch? Send a request and your manager will correct the day."))
            return
        }
        items.forEach { list.addView(itemCard(it)) }
    }

    private fun itemCard(item: RegularizationItem): LinearLayout {
        val c = card()
        val status = item.status.orEmpty()

        val head = row()
        head.addView(txt(formatDay(item.date), 14f, "#1E293B", bold = true).grow())
        head.addView(pill(statusLabel(status), statusColor(status)))
        c.addView(head)

        c.addView(txt(
            "In ${clockOrDash(item.requestedIn)}   ·   Out ${clockOrDash(item.requestedOut)}",
            13f, "#334155"
        ).apply { setPadding(0, dp(4), 0, 0) })

        if (!item.reason.isNullOrBlank()) {
            c.addView(txt("Reason: ${item.reason}", 13f, "#334155").apply { setPadding(0, dp(2), 0, 0) })
        }
        if (!item.decisionNote.isNullOrBlank()) {
            c.addView(txt("Note: ${item.decisionNote}", 12f, "#64748B").apply { setPadding(0, dp(2), 0, 0) })
        }

        if (status == "PENDING") {
            val actions = row().apply { setPadding(0, dp(8), 0, 0) }
            actions.addView(action("Cancel request", "#DC2626") {
                confirm("Cancel this correction request?", "Cancel request") { cancel(item.id) }
            })
            c.addView(actions)
        }
        return c
    }

    private fun statusLabel(status: String): String =
        if (status.isEmpty()) "—" else status.take(1) + status.drop(1).lowercase()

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

    /* ------------------------------------------------------------ new request */

    private fun newRequest() {
        var day = LocalDate.now()
        var inT = ""
        var outT = ""
        val reasonField = input("For example: forgot to press OUT", multiline = true)

        val body = column().apply {
            addView(fieldLabel("Day"))
            addView(dateField(LocalDate.now(), max = LocalDate.now()) { day = it })
            addView(fieldLabel("IN time"))
            addView(timeField("") { inT = it })
            addView(fieldLabel("OUT time"))
            addView(timeField("") { outT = it })
            addView(fieldLabel("Reason"))
            addView(reasonField)
            addView(txt("Times are in your local time. Your manager approves or rejects the request.", 12f, "#64748B").apply {
                setPadding(0, dp(8), 0, 0)
            })
        }

        formDialog("Request a correction", "Send request", body) {
            val reason = reasonField.text.toString().trim()
            when {
                reason.isEmpty() -> {
                    toast("Tell your manager why the day needs correcting")
                    false
                }
                inT.isEmpty() && outT.isEmpty() -> {
                    toast("Give the IN time, the OUT time, or both")
                    false
                }
                else -> {
                    send(RegularizationRequest(
                        date = day.toString(),
                        inTime = inT.takeIf { it.isNotEmpty() },
                        outTime = outT.takeIf { it.isNotEmpty() },
                        reason = reason
                    ))
                    true
                }
            }
        }
    }

    private fun send(body: RegularizationRequest) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = withLoader("Sending request…") {
                    RetrofitClient.apiService.requestCorrection("Bearer $token", body)
                }
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (response.isSuccessful) {
                    toast("Request sent")
                    load()
                } else {
                    toast(apiError(response))
                }
            } catch (e: Exception) {
                toast("Error: ${e.message}")
            }
        }
    }

    private fun cancel(id: Int) {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = withLoader("Cancelling request…") {
                    RetrofitClient.apiService.cancelCorrection("Bearer $token", id)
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
                toast("Request cancelled")
                load()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }
}
