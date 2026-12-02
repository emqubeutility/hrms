
package com.emqube.hrms

import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import androidx.activity.enableEdgeToEdge
import androidx.core.view.ViewCompat
import androidx.core.view.WindowInsetsCompat
import com.emqube.hrms.network.LoginRequest
import com.emqube.hrms.network.RetrofitClient
import kotlinx.coroutines.launch
import java.io.IOException
import com.emqube.hrms.security.TokenStorage
import android.content.Intent

class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContentView(R.layout.activity_main)

        ViewCompat.setOnApplyWindowInsetsListener(
            findViewById(R.id.main)
        ) { v, insets ->

            val systemBars = insets.getInsets(
                WindowInsetsCompat.Type.systemBars()
            )

            v.setPadding(
                systemBars.left,
                systemBars.top,
                systemBars.right,
                systemBars.bottom
            )

            insets
        }

        val etUsername = findViewById<EditText>(R.id.etUsername)
        val etPassword = findViewById<EditText>(R.id.etPassword)
        val btnLogin = findViewById<Button>(R.id.btnLogin)

        btnLogin.setOnClickListener {

            val username = etUsername.text.toString().trim()
            val password = etPassword.text.toString()

            when {
                username.isEmpty() -> {
                    etUsername.error = "Username is required"
                    etUsername.requestFocus()
                }

                password.isEmpty() -> {
                    etPassword.error = "Password is required"
                    etPassword.requestFocus()
                }

                else -> {

                    btnLogin.isEnabled = false
                    btnLogin.text = "PLEASE WAIT..."

                    lifecycleScope.launch {

                        try {

                            val response = RetrofitClient.apiService.login(
                                LoginRequest(username, password)
                            )

                            if (response.isSuccessful) {

                                val loginData = response.body()?.data

                                if (loginData != null) {

                                    TokenStorage.save(
                                        this@MainActivity,
                                        loginData.accessToken,
                                        loginData.refreshToken
                                    )

                                    Toast.makeText(
                                        this@MainActivity,
                                        "Welcome ${loginData.user.username}",
                                        Toast.LENGTH_SHORT
                                    ).show()

                                    val intent = Intent(
                                        this@MainActivity,
                                        AttendanceActivity::class.java
                                    )

                                    startActivity(intent)
                                    finish()

                                } else {
                                    Toast.makeText(
                                        this@MainActivity,
                                        "Invalid server response",
                                        Toast.LENGTH_SHORT
                                    ).show()
                                }

                            } else {

                                Toast.makeText(
                                    this@MainActivity,
                                    "Login failed. Check your credentials.",
                                    Toast.LENGTH_LONG
                                ).show()
                            }

                        } catch (e: IOException) {

                            Toast.makeText(
                                this@MainActivity,
                                "Network error. Check your connection.",
                                Toast.LENGTH_LONG
                            ).show()

                        } catch (e: Exception) {

                            Toast.makeText(
                                this@MainActivity,
                                "Something went wrong: ${e.message}",
                                Toast.LENGTH_LONG
                            ).show()

                        } finally {

                            btnLogin.isEnabled = true
                            btnLogin.text = "LOGIN"
                        }
                    }
                }
            }
        }
    }
}
