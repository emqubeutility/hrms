package com.emqube.hrms

import android.graphics.Color
import android.graphics.drawable.GradientDrawable
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ProgressBar
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity

/**
 * Runs a server call with a "please wait" layer over the screen.
 *
 * The layer dims the screen, shows a spinner and a short message, and swallows taps so the
 * same action cannot be sent twice. It is removed when the call ends, whether it worked or failed.
 * Use it for any action the user waits on (save, send, mark, approve). Do not use it for dialogs:
 * a dialog is a separate window and would sit above the layer.
 */
inline fun <T> AppCompatActivity.withLoader(message: String = "Please wait…", block: () -> T): T {
    val layer = showLoader(message)
    try {
        return block()
    } finally {
        hideLoader(layer)
    }
}

fun AppCompatActivity.showLoader(message: String): View {
    val density = resources.displayMetrics.density
    fun dp(v: Int): Int = (v * density).toInt()

    val card = LinearLayout(this).apply {
        orientation = LinearLayout.VERTICAL
        gravity = Gravity.CENTER_HORIZONTAL
        background = GradientDrawable().apply {
            shape = GradientDrawable.RECTANGLE
            cornerRadius = dp(14).toFloat()
            setColor(Color.WHITE)
        }
        setPadding(dp(24), dp(20), dp(24), dp(20))
        elevation = dp(6).toFloat()
        addView(ProgressBar(this@showLoader))
        addView(TextView(this@showLoader).apply {
            text = message
            setTextColor(Color.parseColor("#1E293B"))
            textSize = 15f
            gravity = Gravity.CENTER
            setPadding(0, dp(12), 0, 0)
        })
    }

    val layer = FrameLayout(this).apply {
        setBackgroundColor(Color.parseColor("#66000000"))
        isClickable = true
        isFocusable = true
        addView(card, FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER))
    }

    findViewById<ViewGroup>(android.R.id.content).addView(
        layer,
        ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT)
    )
    return layer
}

fun hideLoader(layer: View) {
    (layer.parent as? ViewGroup)?.removeView(layer)
}
