
package com.emqube.hrms

import android.Manifest
import android.content.pm.PackageManager
import android.os.Bundle
import android.widget.Button
import android.widget.TextView
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.MarkAttendanceRequest
import com.emqube.hrms.network.RetrofitClient
import com.emqube.hrms.network.TodayAttendance
import com.emqube.hrms.security.TokenStorage
import com.google.android.gms.location.LocationServices
import com.google.android.gms.location.Priority
import com.google.android.gms.tasks.CancellationTokenSource
import kotlinx.coroutines.launch
import kotlinx.coroutines.tasks.await

class AttendanceActivity : AppCompatActivity() {

    private lateinit var btnMark: Button
    private lateinit var tvDate: TextView
    private lateinit var tvTime: TextView
    private lateinit var tvStatus: TextView

    private var currentAttendance: TodayAttendance? = null
    private var pendingMood: String? = null

    private val locationClient by lazy {
        LocationServices.getFusedLocationProviderClient(this)
    }

    private val locationPermissionLauncher =
        registerForActivityResult(
            ActivityResultContracts.RequestMultiplePermissions()
        ) { permissions ->

            val granted =
                permissions[Manifest.permission.ACCESS_FINE_LOCATION] == true ||
                        permissions[Manifest.permission.ACCESS_COARSE_LOCATION] == true

            val attendance = currentAttendance

            if (granted && attendance != null) {
                lifecycleScope.launch {
                    performMarkAttendance(attendance, pendingMood)
                }
            } else if (attendance?.settings?.gpsRequirement == "REQUIRED") {
                showMessage("Location permission is required to mark attendance")
            } else if (attendance != null) {
                lifecycleScope.launch {
                    performMarkAttendance(attendance, pendingMood)
                }
            }

            pendingMood = null
        }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_attendance)

        tvDate = findViewById(R.id.tvDate)
        tvTime = findViewById(R.id.tvTime)
        tvStatus = findViewById(R.id.tvStatus)
        btnMark = findViewById(R.id.btnMarkAttendance)

        btnMark.setOnClickListener {
            currentAttendance?.let { attendance ->
                onMarkButtonClicked(attendance)
            }
        }

        loadAttendance()
    }

    private fun getToken(): String? {
        val token = TokenStorage.getAccessToken(this)

        if (token.isNullOrEmpty()) {
            showMessage("Please login again")
            finish()
            return null
        }

        return token
    }

    private fun loadAttendance() {
        val token = getToken() ?: return

        lifecycleScope.launch {
            try {
                btnMark.isEnabled = false

                val response =
                    RetrofitClient.apiService.getTodayAttendance(
                        "Bearer $token"
                    )

                if (response.isSuccessful) {
                    response.body()?.data?.let {
                        showAttendance(it)
                    } ?: showMessage("Invalid attendance response")
                } else {
                    showMessage("Unable to load attendance: ${response.code()}")
                }

            } catch (e: Exception) {
                showMessage("Error: ${e.message}")
            }
        }
    }

    private fun showAttendance(attendance: TodayAttendance) {
        currentAttendance = attendance

        tvDate.text = attendance.date
        tvTime.text = attendance.localTime

        tvStatus.text =
            attendance.record?.statusName ?: "No attendance marked"

        btnMark.text = "MARK ${attendance.next}"
        btnMark.isEnabled = attendance.canMark

        if (!attendance.canMark) {
            attendance.blockedReason?.let {
                showMessage(it)
            }
        }
    }

    private fun onMarkButtonClicked(attendance: TodayAttendance) {

        // Mood is only relevant for the first IN punch.
        if (
            attendance.next == "IN" &&
            attendance.settings.moodEnabled &&
            attendance.settings.moods.isNotEmpty() &&
            attendance.record?.firstInAt == null
        ) {
            showMoodDialog(attendance)
        } else {
            requestLocationAndMark(attendance, null)
        }
    }

    private fun showMoodDialog(attendance: TodayAttendance) {
        val moods = attendance.settings.moods.toTypedArray()

        AlertDialog.Builder(this)
            .setTitle("How are you feeling?")
            .setItems(moods) { _, position ->
                requestLocationAndMark(
                    attendance,
                    moods[position]
                )
            }
            .setNegativeButton("Cancel", null)
            .show()
    }

    private fun requestLocationAndMark(
        attendance: TodayAttendance,
        mood: String?
    ) {
        pendingMood = mood

        val gpsRequirement = attendance.settings.gpsRequirement

        if (gpsRequirement == "OFF") {
            lifecycleScope.launch {
                performMarkAttendance(attendance, mood)
            }
            return
        }

        val fineGranted = ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        val coarseGranted = ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        if (!fineGranted && !coarseGranted) {
            locationPermissionLauncher.launch(
                arrayOf(
                    Manifest.permission.ACCESS_FINE_LOCATION,
                    Manifest.permission.ACCESS_COARSE_LOCATION
                )
            )
            return
        }

        lifecycleScope.launch {
            performMarkAttendance(attendance, mood)
        }
    }

    private suspend fun getCoordinates(): String? {
        val fineGranted = ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        val coarseGranted = ContextCompat.checkSelfPermission(
            this,
            Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED

        if (!fineGranted && !coarseGranted) return null

        return try {
            val location = locationClient.getCurrentLocation(
                Priority.PRIORITY_HIGH_ACCURACY,
                CancellationTokenSource().token
            ).await()

            location?.let {
                "${"%.6f".format(java.util.Locale.US, it.latitude)}," +
                        "${"%.6f".format(java.util.Locale.US, it.longitude)}"
            }
        } catch (e: Exception) {
            null
        }
    }

    private suspend fun performMarkAttendance(
        attendance: TodayAttendance,
        mood: String?
    ) {
        val token = getToken() ?: return

        try {
            btnMark.isEnabled = false

            val coordinates =
                if (attendance.settings.gpsRequirement != "OFF") {
                    getCoordinates()
                } else {
                    null
                }

            if (
                attendance.settings.gpsRequirement == "REQUIRED" &&
                coordinates.isNullOrEmpty()
            ) {
                showMessage(
                    "Your location is required. Please enable GPS and try again."
                )
                btnMark.isEnabled = attendance.canMark
                return
            }

            val request = MarkAttendanceRequest(
                coordinates = coordinates,
                mood = if (attendance.next == "IN") mood else null
            )

            val response = RetrofitClient.apiService.markAttendance(
                "Bearer $token",
                request
            )

            if (response.isSuccessful) {
                val updatedAttendance = response.body()?.data

                if (updatedAttendance != null) {
                    showAttendance(updatedAttendance)

                    showMessage(
                        "Attendance ${attendance.next} marked successfully"
                    )
                } else {
                    showMessage("Invalid attendance response")
                    loadAttendance()
                }
            } else {
                showMessage("Unable to mark attendance: ${response.code()}")
                loadAttendance()
            }

        } catch (e: Exception) {
            showMessage("Error: ${e.message}")
            loadAttendance()
        } finally {
            pendingMood = null
        }
    }

    private fun showMessage(message: String) {
        Toast.makeText(
            this,
            message,
            Toast.LENGTH_LONG
        ).show()
    }
}
