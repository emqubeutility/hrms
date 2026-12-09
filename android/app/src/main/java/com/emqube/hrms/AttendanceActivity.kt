package com.emqube.hrms

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.util.TypedValue
import android.view.View
import android.view.ViewGroup
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.core.view.GravityCompat
import androidx.drawerlayout.widget.DrawerLayout
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.CurrentUser
import com.emqube.hrms.network.MarkAttendanceRequest
import com.emqube.hrms.network.MenuNode
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.network.TodayAttendance
import com.emqube.hrms.security.TokenStorage
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority
import com.google.android.gms.tasks.CancellationTokenSource
import com.google.android.material.appbar.MaterialToolbar
import com.google.android.material.button.MaterialButton
import kotlinx.coroutines.launch
import kotlinx.coroutines.withTimeoutOrNull
import kotlinx.coroutines.tasks.await
import java.time.ZoneId
import java.time.ZonedDateTime
import java.time.format.DateTimeFormatter
import java.util.Locale

class AttendanceActivity : AppCompatActivity() {

    private lateinit var drawer: DrawerLayout
    private lateinit var navHeader: View
    private lateinit var navMenuContainer: LinearLayout
    private lateinit var btnLogout: MaterialButton
    private lateinit var toolbar: MaterialToolbar
    private lateinit var tvError: TextView
    private lateinit var tvDate: TextView
    private lateinit var tvTime: TextView
    private lateinit var tvStatus: TextView
    private lateinit var tvSummary: TextView
    private lateinit var tvMoodPrompt: TextView
    private lateinit var moodRow: LinearLayout
    private lateinit var btnMark: MaterialButton
    private lateinit var tvBlocked: TextView
    private lateinit var tvLocationNote: TextView
    private lateinit var punchList: LinearLayout

    private var currentAttendance: TodayAttendance? = null
    private var pendingMood: String? = null
    private var busy = false

    private var menuNodes: List<MenuNode> = emptyList()

    private val locationClient by lazy {
        LocationServices.getFusedLocationProviderClient(this)
    }

    // The app marks attendance whatever the answer: performMark() only refuses when GPS is REQUIRED and no fix exists.
    private val locationPermissionLauncher =
        registerForActivityResult(ActivityResultContracts.RequestMultiplePermissions()) { _ ->
            val mood = pendingMood
            pendingMood = null
            currentAttendance?.let { attendance ->
                lifecycleScope.launch { performMark(attendance, mood) }
            }
        }

    // Keeps the clock ticking while the screen is visible.
    private val clockHandler = Handler(Looper.getMainLooper())
    private val clockTick = object : Runnable {
        override fun run() {
            renderClock()
            clockHandler.postDelayed(this, 1000)
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_attendance)

        drawer = findViewById(R.id.drawerLayout)
        navHeader = findViewById(R.id.navHeaderView)
        navMenuContainer = findViewById(R.id.navMenuContainer)
        toolbar = findViewById(R.id.toolbar)
        tvError = findViewById(R.id.tvError)
        tvDate = findViewById(R.id.tvDate)
        tvTime = findViewById(R.id.tvTime)
        tvStatus = findViewById(R.id.tvStatus)
        tvSummary = findViewById(R.id.tvSummary)
        tvMoodPrompt = findViewById(R.id.tvMoodPrompt)
        moodRow = findViewById(R.id.moodRow)
        btnMark = findViewById(R.id.btnMarkAttendance)
        tvBlocked = findViewById(R.id.tvBlocked)
        tvLocationNote = findViewById(R.id.tvLocationNote)
        punchList = findViewById(R.id.punchList)

        toolbar.setNavigationIcon(R.drawable.ic_menu_hamburger)
        toolbar.setNavigationOnClickListener { drawer.openDrawer(GravityCompat.START) }

        btnLogout = findViewById(R.id.btnLogout)
        btnLogout.setOnClickListener {
            drawer.closeDrawer(GravityCompat.START)
            logout()
        }

        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                if (drawer.isDrawerOpen(GravityCompat.START)) {
                    drawer.closeDrawer(GravityCompat.START)
                } else {
                    isEnabled = false
                    onBackPressedDispatcher.onBackPressed()
                }
            }
        })

        btnMark.setOnClickListener {
            currentAttendance?.let { requestMark(it, null) }
        }

        updateEnabled()
        renderDrawerMenu()
        loadProfile()
        loadMenu()
        loadAttendance()
    }

    override fun onResume() {
        super.onResume()
        clockHandler.post(clockTick)
    }

    override fun onPause() {
        super.onPause()
        clockHandler.removeCallbacks(clockTick)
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
        Toast.makeText(this, "Please login again", Toast.LENGTH_LONG).show()
        goToLogin()
    }

    private fun goToLogin() {
        startActivity(
            Intent(this, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK)
        )
        finish()
    }

    private fun logout() {
        val refreshToken = TokenStorage.getRefreshToken(this)
        lifecycleScope.launch {
            try {
                if (!refreshToken.isNullOrEmpty()) {
                    withLoader("Signing out…") { RetrofitClient.apiService.logout(refreshToken) }
                }
            } catch (e: Exception) {
                // Still sign out on this device when the server cannot be reached.
            }
            TokenStorage.clear(this@AttendanceActivity)
            goToLogin()
        }
    }

    /* ------------------------------------------------------------ account */

    private fun loadProfile() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMe("Bearer $token")
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                response.body()?.data?.let { bindUser(it) }
            } catch (e: Exception) {
                // Header keeps its placeholder text; attendance still loads.
            }
        }
    }

    private fun bindUser(user: CurrentUser) {
        val name = listOfNotNull(user.profile?.name, user.profile?.lastName)
            .joinToString(" ")
            .ifBlank { user.username ?: "User" }
        val role = user.userType?.name ?: "User"

        toolbar.subtitle = name

        navHeader.findViewById<TextView>(R.id.tvNavInitials).text = initialsOf(name)
        navHeader.findViewById<TextView>(R.id.tvNavName).text = name
        navHeader.findViewById<TextView>(R.id.tvNavRole).text = role
    }

    private fun initialsOf(name: String): String {
        val parts = name.trim().split(Regex("\\s+")).filter { it.isNotEmpty() }
        return parts.take(2).joinToString("") { it.first().uppercase() }.ifEmpty { "?" }
    }

    /* ------------------------------------------------------------ menu */

    private fun loadMenu() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getMyMenu("Bearer $token")
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                menuNodes = response.body()?.data.orEmpty()
                renderDrawerMenu()
            } catch (e: Exception) {
                // Drawer keeps the attendance entry and Logout if the menu cannot load.
            }
        }
    }

    /**
     * Rebuilds the drawer as a custom accordion. The "Time & Attendance" section is always
     * shown first. Additional sections from the RBAC menu appear below if the server grants them.
     */
    private fun renderDrawerMenu() {
        navMenuContainer.removeAllViews()

        // Hardcoded entries always shown at the top of the Time & Attendance section
        val hardcodedAttendance: List<Pair<String, (() -> Unit)?>> = listOf(
            "Mark Attendance" to null,
            "My Attendance" to { startActivity(Intent(this, MyAttendanceActivity::class.java)) }
        )

        var attendanceSectionRendered = false

        for (node in menuNodes.sortedBy { it.displayOrder ?: 0 }) {
            val isAttendanceNode = node.name.orEmpty().contains("attendance", ignoreCase = true)
            val allowed = node.children.orEmpty()
                .filter { val p = it.pageUrl; !p.isNullOrBlank() && isAllowedPage(p) }

            if (isAttendanceNode && !attendanceSectionRendered) {
                // Merge hardcoded items + RBAC items into one section
                val merged = hardcodedAttendance + allowed.map { child ->
                    child.name.orEmpty() to { openPage(child.pageUrl.orEmpty(), child.name.orEmpty()) }
                }
                addSection(
                    title = "Time & Attendance",
                    children = merged,
                    startExpanded = true,
                    addTopDivider = false
                )
                attendanceSectionRendered = true
            } else if (allowed.isNotEmpty()) {
                addSection(
                    title = node.name.orEmpty(),
                    children = allowed.map { child ->
                        child.name.orEmpty() to { openPage(child.pageUrl.orEmpty(), child.name.orEmpty()) }
                    },
                    startExpanded = false,
                    addTopDivider = true
                )
            } else {
                val page = node.pageUrl
                if (!page.isNullOrBlank() && isAllowedPage(page)) {
                    addDivider()
                    addFlatItem(node.name.orEmpty()) { openPage(page, node.name.orEmpty()) }
                }
            }
        }

        // If RBAC returned no attendance node (e.g. employee role), show the hardcoded section alone
        if (!attendanceSectionRendered) {
            addSection(
                title = "Time & Attendance",
                children = hardcodedAttendance,
                startExpanded = true,
                addTopDivider = false
            )
        }
    }

    private fun addSection(
        title: String,
        children: List<Pair<String, (() -> Unit)?>>,
        startExpanded: Boolean,
        addTopDivider: Boolean
    ) {
        if (addTopDivider) addDivider()

        val childContainer = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            visibility = if (startExpanded) View.VISIBLE else View.GONE
        }

        val chevron = TextView(this).apply {
            text = if (startExpanded) "▾" else "▸"
            textSize = 16f
            setTextColor(Color.parseColor("#64748B"))
            gravity = android.view.Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(dp(28), LinearLayout.LayoutParams.WRAP_CONTENT)
        }

        val header = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            setPadding(dp(20), dp(14), dp(16), dp(14))
            gravity = android.view.Gravity.CENTER_VERTICAL
            isClickable = true
            isFocusable = true
            val tv = TypedValue()
            theme.resolveAttribute(android.R.attr.selectableItemBackground, tv, true)
            setBackgroundResource(tv.resourceId)
        }
        header.addView(TextView(this).apply {
            text = title
            textSize = 14f
            setTextColor(Color.parseColor("#1E293B"))
            setTypeface(null, Typeface.BOLD)
            layoutParams = LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f)
        })
        header.addView(chevron)
        header.setOnClickListener {
            val expanding = childContainer.visibility == View.GONE
            childContainer.visibility = if (expanding) View.VISIBLE else View.GONE
            chevron.text = if (expanding) "▾" else "▸"
        }

        for ((label, action) in children) {
            childContainer.addView(TextView(this).apply {
                text = label
                textSize = 14f
                setTextColor(Color.parseColor("#475569"))
                setPadding(dp(36), dp(12), dp(20), dp(12))
                isClickable = true
                isFocusable = true
                val tv = TypedValue()
                theme.resolveAttribute(android.R.attr.selectableItemBackground, tv, true)
                setBackgroundResource(tv.resourceId)
                setOnClickListener {
                    drawer.closeDrawer(GravityCompat.START)
                    action?.invoke()
                }
            })
        }

        navMenuContainer.addView(header)
        navMenuContainer.addView(childContainer)
    }

    private fun addFlatItem(label: String, action: () -> Unit) {
        navMenuContainer.addView(TextView(this).apply {
            text = label
            textSize = 14f
            setTextColor(Color.parseColor("#475569"))
            setPadding(dp(20), dp(14), dp(20), dp(14))
            isClickable = true
            isFocusable = true
            val tv = TypedValue()
            theme.resolveAttribute(android.R.attr.selectableItemBackground, tv, true)
            setBackgroundResource(tv.resourceId)
            setOnClickListener {
                drawer.closeDrawer(GravityCompat.START)
                action()
            }
        })
    }

    private fun addDivider() {
        navMenuContainer.addView(View(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(1)
            ).apply { setMargins(dp(20), dp(4), dp(20), dp(4)) }
            setBackgroundColor(Color.parseColor("#E2E8F0"))
        })
    }

    /** Only attendance and leave pages appear in the drawer; hardcoded pages are excluded to avoid duplicates. */
    private fun isAllowedPage(page: String): Boolean =
        page != ATTENDANCE_PAGE && page != MY_ATTENDANCE_PAGE &&
        ALLOWED_SECTIONS.any { page == it || page.startsWith("$it/") }

    /** Native screens for the attendance and leave pages; anything else opens in the in-app WebView. */
    private fun openPage(page: String, title: String) {
        NATIVE_PAGES[page]?.let { native ->
            startActivity(Intent(this, native))
            return
        }
        startActivity(
            Intent(this, WebPageActivity::class.java)
                .putExtra(WebPageActivity.EXTRA_PATH, page)
                .putExtra(WebPageActivity.EXTRA_TITLE, title)
        )
    }

    /* ------------------------------------------------------------ attendance */

    private fun loadAttendance() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getTodayAttendance("Bearer $token")
                if (response.code() == 401) {
                    sessionExpired()
                } else if (response.isSuccessful) {
                    val attendance = response.body()?.data
                    if (attendance != null) {
                        showAttendance(attendance)
                    } else {
                        showError("Invalid attendance response")
                    }
                } else {
                    showError(serverMessage(response) ?: "Unable to load attendance: ${response.code()}")
                }
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }

    /** Reads the `message.text` the API sends with an error (e.g. the 403 "not linked to an employee"). */
    private fun serverMessage(response: retrofit2.Response<*>): String? = try {
        org.json.JSONObject(response.errorBody()?.string().orEmpty())
            .optJSONObject("message")
            ?.optString("text")
            ?.takeIf { it.isNotBlank() }
    } catch (e: Exception) {
        null
    }

    private fun showAttendance(attendance: TodayAttendance) {
        currentAttendance = attendance
        val zone = zoneOf(attendance.timeZone)
        val record = attendance.record

        // Status pill, coloured by the status the server sends (fallback: grey).
        tvStatus.text = record?.statusName ?: "No attendance marked"
        tvStatus.background = pill(parseColor(record?.statusColor, "#64748B"))

        tvSummary.text = summaryText(attendance, zone)

        btnMark.text = "MARK ${attendance.next}"
        btnMark.backgroundTintList = ColorStateList.valueOf(
            if (attendance.next == "OUT") RED else GREEN
        )

        val blocked = attendance.blockedReason
        if (!attendance.canMark && !blocked.isNullOrBlank()) {
            tvBlocked.text = blocked
            tvBlocked.visibility = View.VISIBLE
        } else {
            tvBlocked.visibility = View.GONE
        }

        renderMoods(attendance)
        renderPunches(attendance, zone)
        renderClock()
        updateEnabled()
    }

    private fun renderMoods(attendance: TodayAttendance) {
        // Mood is asked on the first IN of the day only.
        val show = attendance.next == "IN" &&
                attendance.settings.moodEnabled &&
                attendance.settings.moods.isNotEmpty() &&
                attendance.record?.firstInAt == null

        tvMoodPrompt.visibility = if (show) View.VISIBLE else View.GONE
        moodRow.visibility = if (show) View.VISIBLE else View.GONE
        moodRow.removeAllViews()
        if (!show) return

        attendance.settings.moods.forEach { mood ->
            val chip = MaterialButton(this).apply {
                text = listOfNotNull(MOOD_ICON[mood], mood).joinToString(" ")
                isAllCaps = false
                setTextColor(Color.parseColor("#1E293B"))
                backgroundTintList = ColorStateList.valueOf(Color.WHITE)
                strokeColor = ColorStateList.valueOf(Color.parseColor("#CBD5E1"))
                strokeWidth = dp(1)
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                    setMargins(dp(4), 0, dp(4), 0)
                }
                setOnClickListener { currentAttendance?.let { requestMark(it, mood) } }
            }
            moodRow.addView(chip)
        }
        updateEnabled()
    }

    private fun renderPunches(attendance: TodayAttendance, zone: ZoneId) {
        punchList.removeAllViews()

        if (attendance.punches.isEmpty()) {
            punchList.addView(TextView(this).apply {
                text = "No punches yet today"
                setTextColor(Color.parseColor("#64748B"))
                textSize = 14f
                setPadding(0, dp(8), 0, dp(8))
            })
            return
        }

        attendance.punches.forEach { punch ->
            val row = LinearLayout(this).apply {
                orientation = LinearLayout.HORIZONTAL
                setPadding(0, dp(8), 0, dp(8))
            }
            row.addView(TextView(this).apply {
                text = punch.type
                setTypeface(null, Typeface.BOLD)
                setTextColor(if (punch.type == "IN") GREEN else RED)
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            })
            row.addView(TextView(this).apply {
                text = formatTime(punch.at, zone) ?: punch.at
                setTextColor(Color.parseColor("#334155"))
                typeface = Typeface.MONOSPACE
            })
            punchList.addView(row)
        }
    }

    private fun summaryText(attendance: TodayAttendance, zone: ZoneId): String {
        val record = attendance.record ?: return "Press IN when you start and OUT when you finish."
        val parts = mutableListOf<String>()
        formatTime(record.firstInAt, zone)?.let { parts += "In $it" }
        formatTime(record.lastOutAt, zone)?.let { parts += "Out $it" }
        if (record.lateMinutes > 0) parts += "${record.lateMinutes} min late"
        record.workedMinutes?.let { parts += "Worked ${minutesText(it)}" }
        return if (parts.isEmpty()) "No punches yet" else parts.joinToString("  •  ")
    }

    /* ------------------------------------------------------------ marking */

    private fun requestMark(attendance: TodayAttendance, mood: String?) {
        if (busy) return

        if (attendance.settings.gpsRequirement != "OFF" && !hasLocationPermission()) {
            pendingMood = mood
            locationPermissionLauncher.launch(
                arrayOf(
                    Manifest.permission.ACCESS_FINE_LOCATION,
                    Manifest.permission.ACCESS_COARSE_LOCATION
                )
            )
            return
        }

        lifecycleScope.launch { performMark(attendance, mood) }
    }

    private suspend fun performMark(attendance: TodayAttendance, mood: String?) {
        val token = accessToken() ?: return
        setBusy(true)
        try {
            hideError()

            val coordinates =
                if (attendance.settings.gpsRequirement != "OFF") {
                    withLoader("Getting your location…") { getCoordinates() }
                } else null

            if (attendance.settings.gpsRequirement == "REQUIRED" && coordinates.isNullOrEmpty()) {
                showError("Your location is required. Please enable GPS and try again.")
                return
            }

            val response = withLoader("Marking ${attendance.next}…") {
                RetrofitClient.apiService.markAttendance(
                    "Bearer $token",
                    MarkAttendanceRequest(
                        coordinates = coordinates,
                        mood = if (attendance.next == "IN") mood else null
                    )
                )
            }

            if (response.code() == 401) {
                sessionExpired()
                return
            }

            val updated = response.body()?.data
            if (response.isSuccessful && updated != null) {
                showAttendance(updated)
                Toast.makeText(this, "Attendance ${attendance.next} marked successfully", Toast.LENGTH_SHORT).show()
            } else {
                showError(
                    if (response.isSuccessful) "Invalid attendance response"
                    else "Unable to mark attendance: ${response.code()}"
                )
                loadAttendance()
            }
        } catch (e: Exception) {
            showError("Error: ${e.message}")
            loadAttendance()
        } finally {
            setBusy(false)
        }
    }

    private fun hasLocationPermission(): Boolean {
        val fine = ContextCompat.checkSelfPermission(
            this, Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED
        val coarse = ContextCompat.checkSelfPermission(
            this, Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED
        return fine || coarse
    }

    private suspend fun getCoordinates(): String? {
        if (!hasLocationPermission()) {
            setLocationNote("Location permission is off, so your position was not recorded.")
            return null
        }

        return try {
            // GPS can take a long time indoors. Stop waiting after a while so the punch is not stuck.
            val location = withTimeoutOrNull(LOCATION_TIMEOUT_MS) {
                locationClient.getCurrentLocation(
                    Priority.PRIORITY_HIGH_ACCURACY,
                    CancellationTokenSource().token
                ).await()
            }

            if (location == null) {
                setLocationNote("Could not get your location. Turn on GPS and try again.")
                null
            } else {
                setLocationNote(null)
                "%.6f,%.6f".format(Locale.US, location.latitude, location.longitude)
            }
        } catch (e: Exception) {
            setLocationNote("Could not get your location.")
            null
        }
    }

    /* ------------------------------------------------------------ UI helpers */

    private fun setBusy(value: Boolean) {
        busy = value
        updateEnabled()
    }

    /** Buttons are live only when the server says this punch is allowed and nothing is in flight. */
    private fun updateEnabled() {
        val canAct = !busy && currentAttendance?.canMark == true
        btnMark.isEnabled = canAct
        for (i in 0 until moodRow.childCount) {
            moodRow.getChildAt(i).isEnabled = canAct
        }
    }

    private fun renderClock() {
        val now = ZonedDateTime.now(zoneOf(currentAttendance?.timeZone))
        tvDate.text = now.format(DATE_FORMAT)
        tvTime.text = now.format(CLOCK_FORMAT)
    }

    private fun showError(message: String) {
        tvError.text = message
        tvError.visibility = View.VISIBLE
    }

    private fun hideError() {
        tvError.text = ""
        tvError.visibility = View.GONE
    }

    private fun setLocationNote(message: String?) {
        if (message.isNullOrBlank()) {
            tvLocationNote.visibility = View.GONE
        } else {
            tvLocationNote.text = message
            tvLocationNote.visibility = View.VISIBLE
        }
    }

    private fun zoneOf(timeZone: String?): ZoneId {
        if (timeZone.isNullOrBlank()) return ZoneId.systemDefault()
        return try {
            ZoneId.of(timeZone)
        } catch (e: Exception) {
            ZoneId.systemDefault()
        }
    }

    private fun formatTime(iso: String?, zone: ZoneId): String? {
        if (iso.isNullOrBlank()) return null
        return try {
            ZonedDateTime.parse(iso).withZoneSameInstant(zone).format(TIME_FORMAT)
        } catch (e: Exception) {
            null
        }
    }

    private fun minutesText(minutes: Int): String {
        val h = minutes / 60
        val m = minutes % 60
        return if (h > 0) "${h}h ${m}m" else "${m}m"
    }

    private fun parseColor(hex: String?, fallback: String): Int =
        try {
            Color.parseColor(hex ?: fallback)
        } catch (e: Exception) {
            Color.parseColor(fallback)
        }

    private fun pill(color: Int) = GradientDrawable().apply {
        shape = GradientDrawable.RECTANGLE
        cornerRadius = dp(20).toFloat()
        setColor(color)
    }

    private fun dp(value: Int): Int = (value * resources.displayMetrics.density).toInt()

    companion object {
        private const val ATTENDANCE_PAGE = "/attendance/mark"
        private const val LOCATION_TIMEOUT_MS = 15_000L
        private const val MY_ATTENDANCE_PAGE = "/attendance/my"
        private val ALLOWED_SECTIONS = listOf("/attendance", "/leave")

        /** Web page path to the native screen that replaces it. */
        private val NATIVE_PAGES: Map<String, Class<*>> = mapOf(
            MY_ATTENDANCE_PAGE to MyAttendanceActivity::class.java,
            "/attendance/team" to TeamAttendanceActivity::class.java,
            "/attendance/corrections" to CorrectionRequestsActivity::class.java,
            "/attendance/reports" to AttendanceReportsActivity::class.java,
            "/leave/my" to MyLeaveActivity::class.java,
            "/leave/comp-off" to MyCompOffActivity::class.java,
            "/leave/team" to TeamLeaveActivity::class.java,
        )

        private val GREEN = Color.parseColor("#16A34A")
        private val RED = Color.parseColor("#DC2626")
        private val MOOD_ICON = mapOf("Happy" to "😊", "OK" to "😐", "Sad" to "😞")
        private val DATE_FORMAT = DateTimeFormatter.ofPattern("EEEE, d MMMM yyyy", Locale.ENGLISH)
        private val CLOCK_FORMAT = DateTimeFormatter.ofPattern("h:mm:ss a", Locale.ENGLISH)
        private val TIME_FORMAT = DateTimeFormatter.ofPattern("h:mm a", Locale.ENGLISH)
    }
}
