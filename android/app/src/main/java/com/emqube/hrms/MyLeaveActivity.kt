package com.emqube.hrms

import android.os.Bundle
import android.widget.LinearLayout
import android.widget.TextView
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.LeaveApplicationItem
import com.emqube.hrms.network.LeaveBalanceItem
import com.emqube.hrms.network.LeavePreviewItem
import com.emqube.hrms.network.LeaveRequestBody
import com.emqube.hrms.network.LeaveTypeItem
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch
import java.time.LocalDate

/**
 * The employee's own leave (pages/leave/my.tsx): balances, apply, edit while pending, cancel.
 * Leave documents are not handled here yet.
 */
class MyLeaveActivity : BaseScreenActivity() {

    private var types: List<LeaveTypeItem> = emptyList()
    private var balances: List<LeaveBalanceItem> = emptyList()
    private var applications: List<LeaveApplicationItem> = emptyList()

    private lateinit var balanceBox: LinearLayout
    private lateinit var listBox: LinearLayout

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("My leave")

        add(button("Apply for leave") { openForm(null) })
        add(sectionTitle("Balances"))
        balanceBox = column()
        add(balanceBox)
        add(sectionTitle("My applications"))
        listBox = column()
        add(listBox)

        loadTypes()
        reloadAll()
    }

    private fun sectionTitle(text: String): TextView =
        txt(text, 15f, "#1E293B", bold = true).apply { setPadding(0, dp(8), 0, dp(6)) }

    private fun loadTypes() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMyLeaveTypes("Bearer $token")
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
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
                if (balanceResponse.code() == 401 || leaveResponse.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!balanceResponse.isSuccessful || !leaveResponse.isSuccessful) {
                    showError("Could not load leave: ${balanceResponse.code()} / ${leaveResponse.code()}")
                    return@launch
                }
                hideError()
                balances = balanceResponse.body()?.data.orEmpty()
                applications = leaveResponse.body()?.data.orEmpty().sortedByDescending { it.fromDate.orEmpty() }
                renderBalances()
                renderApplications()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    private fun renderBalances() {
        balanceBox.removeAllViews()
        if (balances.isEmpty()) {
            balanceBox.addView(emptyState("No leave balances."))
            return
        }
        balances.forEach { b ->
            val c = card()
            c.addView(txt(b.name.orEmpty(), 14f, "#1E293B", bold = true))
            if (b.balanceTracking == true) {
                c.addView(txt(
                    "Balance ${fmt(b.balance)}   ·   Pending ${fmt(b.pending)}   ·   Available ${fmt(b.available)}",
                    13f, "#334155"
                ).apply { setPadding(0, dp(4), 0, 0) })
                if (!b.nextExpiry.isNullOrBlank()) {
                    c.addView(txt("Next expiry ${formatDay(b.nextExpiry)}", 12f, "#64748B"))
                }
            } else {
                c.addView(txt("No balance tracking for this type", 12f, "#64748B"))
            }
            balanceBox.addView(c)
        }
    }

    private fun renderApplications() {
        listBox.removeAllViews()
        if (applications.isEmpty()) {
            listBox.addView(emptyState("No leave yet."))
            return
        }
        applications.forEach { listBox.addView(applicationCard(it)) }
    }

    private fun applicationCard(a: LeaveApplicationItem): LinearLayout {
        val c = card()
        val head = row()
        head.addView(txt(a.leaveType?.name.orEmpty(), 14f, "#1E293B", bold = true).grow())
        head.addView(pill(statusLabel(a.status), statusColor(a.status)))
        c.addView(head)
        if (!a.variant.isNullOrBlank()) c.addView(txt(a.variant, 12f, "#64748B"))

        val range = when {
            a.toDate != null && a.toDate != a.fromDate -> "${formatDay(a.fromDate)} to ${formatDay(a.toDate)}"
            !a.halfDayPart.isNullOrBlank() -> "${formatDay(a.fromDate)} (${a.halfDayPart.lowercase()} half)"
            else -> formatDay(a.fromDate)
        }
        c.addView(txt(range, 13f, "#334155").apply { setPadding(0, dp(4), 0, 0) })

        var days = "${fmt(a.totalDays)} day(s)"
        if ((a.sandwichDays ?: 0.0) > 0) days += "  (incl. ${fmt(a.sandwichDays)} sandwich)"
        c.addView(txt(days, 12f, "#475569"))

        val note = a.decisionNote?.takeIf { it.isNotBlank() } ?: a.reason?.takeIf { it.isNotBlank() }
        if (note != null) c.addView(txt(note, 12f, "#64748B"))

        val actions = row()
        if (a.status == "PENDING") {
            actions.addView(action("Edit") { openForm(a) })
        }
        val cancellable = a.status == "PENDING" || a.status == "MANAGER_APPROVED" ||
            (a.status == "APPROVED" && (a.fromDate ?: "") > LocalDate.now().toString())
        if (cancellable) {
            actions.addView(action("Cancel", "#DC2626") { confirmCancel(a) })
        }
        if (actions.childCount > 0) c.addView(actions)
        return c
    }

    private fun statusLabel(status: String?): String = when (status) {
        "PENDING" -> "Waiting for approval"
        "MANAGER_APPROVED" -> "Manager approved"
        "APPROVED" -> "Approved"
        "REJECTED" -> "Rejected"
        "CANCELLED" -> "Cancelled"
        else -> status.orEmpty()
    }

    private fun statusColor(status: String?): Int = when (status) {
        "PENDING" -> parseColor("#B45309", "#B45309")
        "MANAGER_APPROVED" -> parseColor("#2563EB", "#2563EB")
        "APPROVED" -> parseColor("#16A34A", "#16A34A")
        "REJECTED" -> parseColor("#DC2626", "#DC2626")
        else -> parseColor("#64748B", "#64748B")
    }

    private fun confirmCancel(a: LeaveApplicationItem) {
        confirm("Cancel ${a.leaveType?.name.orEmpty()} from ${a.fromDate} to ${a.toDate}?", "Cancel leave") {
            val token = accessToken() ?: return@confirm
            lifecycleScope.launch {
                try {
                    val response = RetrofitClient.apiService.cancelLeave("Bearer $token", a.id)
                    if (response.code() == 401) {
                        sessionExpired()
                        return@launch
                    }
                    if (!response.isSuccessful) {
                        showError(apiError(response))
                        return@launch
                    }
                    hideError()
                    toast("Leave cancelled")
                    reloadAll()
                } catch (e: Exception) {
                    showError("Error: ${e.message}")
                }
            }
        }
    }

    /** Apply (editing == null) or edit a pending leave. */
    private fun openForm(editing: LeaveApplicationItem?) {
        if (types.isEmpty()) {
            toast("No leave types available yet")
            return
        }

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
            typeId = it.toInt()
            variant = ""
            buildExtras()
        })

        form.addView(fieldLabel("From"))
        form.addView(dateField(from) {
            from = it
            if (to.isBefore(from)) {
                to = from
                toField?.text = to.toString()
            }
            buildExtras()
        })
        form.addView(fieldLabel("To"))
        toField = dateField(to) {
            to = it
            if (to.isBefore(from)) {
                to = from
                toField?.text = to.toString()
            }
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

        formDialog(
            if (editing == null) "Apply for leave" else "Edit leave",
            if (editing == null) "Send" else "Save",
            form
        ) {
            if (typeOf() == null) {
                toast("Choose a leave type")
                return@formDialog false
            }
            if (to.isBefore(from)) {
                toast("The end date cannot be before the start date")
                return@formDialog false
            }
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
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    label.text = apiError(response)
                    return@launch
                }
                label.text = previewText(response.body()?.data)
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
                val response = if (editingId == null) {
                    RetrofitClient.apiService.applyLeave("Bearer $token", req)
                } else {
                    RetrofitClient.apiService.updateLeave("Bearer $token", editingId, req)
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
                toast(if (editingId == null) "Leave sent for approval" else "Leave changed. Waiting for approval.")
                reloadAll()
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }
}
