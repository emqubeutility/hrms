package com.emqube.hrms

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.AppCompatActivity
import com.emqube.hrms.network.WebConfig
import com.emqube.hrms.security.TokenStorage
import com.google.android.material.appbar.MaterialToolbar
import org.json.JSONObject

/** Shows a web-app page inside the app, signed in with the same tokens as the native app. */
class WebPageActivity : AppCompatActivity() {

    private lateinit var webView: WebView
    private var targetUrl = WebConfig.BASE_URL
    private var seeded = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_web_page)

        val toolbar = findViewById<MaterialToolbar>(R.id.toolbar)
        toolbar.title = intent.getStringExtra(EXTRA_TITLE) ?: "HRMS"
        toolbar.setNavigationIcon(R.drawable.ic_arrow_back)
        toolbar.setNavigationOnClickListener { finish() }

        targetUrl = WebConfig.BASE_URL + intent.getStringExtra(EXTRA_PATH).orEmpty()

        webView = findViewById(R.id.webView)
        webView.settings.javaScriptEnabled = true
        webView.settings.domStorageEnabled = true
        webView.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(view: WebView?, request: WebResourceRequest?): Boolean {
                val url = request?.url?.toString() ?: return false
                // Stay in the app for the web app's own pages; anything else goes to the browser.
                if (url.startsWith(WebConfig.BASE_URL)) return false
                startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                return true
            }

            override fun onPageFinished(view: WebView?, url: String?) {
                // First load is /login. Once that origin is open, hand over the tokens and show the requested page.
                if (!seeded && view != null) {
                    seeded = true
                    signIn(view)
                }
            }
        }

        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                if (webView.canGoBack()) webView.goBack() else finish()
            }
        })

        webView.loadUrl("${WebConfig.BASE_URL}/login")
    }

    /** The web app keeps its tokens in localStorage, so the same values sign the WebView in. */
    private fun signIn(view: WebView) {
        val access = TokenStorage.getAccessToken(this)
        val refresh = TokenStorage.getRefreshToken(this)
        val script = buildString {
            if (access != null) append("localStorage.setItem('accessToken', ${JSONObject.quote(access)});")
            if (refresh != null) append("localStorage.setItem('refreshToken', ${JSONObject.quote(refresh)});")
        }
        view.evaluateJavascript(script) { view.loadUrl(targetUrl) }
    }

    companion object {
        const val EXTRA_PATH = "path"
        const val EXTRA_TITLE = "title"
    }
}
