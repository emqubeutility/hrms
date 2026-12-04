package com.emqube.hrms

import android.os.Bundle
import androidx.lifecycle.lifecycleScope
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch

/** The employee's comp off credits and how much is left (pages/leave/comp-off.tsx). */
class MyCompOffActivity : BaseScreenActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setupScreen("My comp off")
        load()
    }

    private fun load() {
        val token = accessToken() ?: return
        lifecycleScope.launch {
            try {
                val response = RetrofitClient.apiService.getCompOff("Bearer $token", "me")
                if (response.code() == 401) {
                    sessionExpired()
                    return@launch
                }
                if (!response.isSuccessful) {
                    showError(apiError(response))
                    return@launch
                }
                hideError()
                compOffSection(response.body()?.data.orEmpty(), team = false)
            } catch (e: Exception) {
                showError("Error: ${e.message}")
            }
        }
    }
}
