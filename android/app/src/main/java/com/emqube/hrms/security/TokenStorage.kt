
package com.emqube.hrms.security

import android.content.Context
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.util.Base64
import java.security.KeyStore
import javax.crypto.Cipher
import javax.crypto.KeyGenerator
import javax.crypto.SecretKey
import javax.crypto.spec.GCMParameterSpec

object TokenStorage {

    private const val KEY_ALIAS = "HRMS_TOKEN_KEY"
    private const val PREFS_NAME = "hrms_secure_prefs"
    private const val ACCESS_KEY = "access_token"
    private const val REFRESH_KEY = "refresh_token"

    private fun getSecretKey(): SecretKey {
        val keyStore = KeyStore.getInstance("AndroidKeyStore")
        keyStore.load(null)

        val existingKey = keyStore.getKey(KEY_ALIAS, null)
        if (existingKey != null) {
            return existingKey as SecretKey
        }

        val generator = KeyGenerator.getInstance(
            KeyProperties.KEY_ALGORITHM_AES,
            "AndroidKeyStore"
        )

        val spec = KeyGenParameterSpec.Builder(
            KEY_ALIAS,
            KeyProperties.PURPOSE_ENCRYPT or
                    KeyProperties.PURPOSE_DECRYPT
        )
            .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
            .setEncryptionPaddings(
                KeyProperties.ENCRYPTION_PADDING_NONE
            )
            .setRandomizedEncryptionRequired(true)
            .build()

        generator.init(spec)
        return generator.generateKey()
    }

    private fun encrypt(value: String): String {
        val cipher = Cipher.getInstance("AES/GCM/NoPadding")
        cipher.init(Cipher.ENCRYPT_MODE, getSecretKey())

        val encrypted = cipher.doFinal(value.toByteArray(Charsets.UTF_8))

        val iv = Base64.encodeToString(
            cipher.iv,
            Base64.NO_WRAP
        )

        val data = Base64.encodeToString(
            encrypted,
            Base64.NO_WRAP
        )

        return "$iv.$data"
    }

    private fun decrypt(value: String): String {
        val parts = value.split(".", limit = 2)

        require(parts.size == 2) { "Invalid encrypted token" }

        val iv = Base64.decode(parts[0], Base64.NO_WRAP)
        val encrypted = Base64.decode(parts[1], Base64.NO_WRAP)

        val cipher = Cipher.getInstance("AES/GCM/NoPadding")

        cipher.init(
            Cipher.DECRYPT_MODE,
            getSecretKey(),
            GCMParameterSpec(128, iv)
        )

        return String(
            cipher.doFinal(encrypted),
            Charsets.UTF_8
        )
    }

    fun save(
        context: Context,
        accessToken: String,
        refreshToken: String
    ) {
        val prefs = context.getSharedPreferences(
            PREFS_NAME,
            Context.MODE_PRIVATE
        )

        prefs.edit()
            .putString(ACCESS_KEY, encrypt(accessToken))
            .putString(REFRESH_KEY, encrypt(refreshToken))
            .apply()
    }

    fun getAccessToken(context: Context): String? {
        return getToken(context, ACCESS_KEY)
    }

    fun getRefreshToken(context: Context): String? {
        return getToken(context, REFRESH_KEY)
    }

    private fun getToken(context: Context, key: String): String? {
        return try {
            val prefs = context.getSharedPreferences(
                PREFS_NAME,
                Context.MODE_PRIVATE
            )

            prefs.getString(key, null)?.let { decrypt(it) }
        } catch (e: Exception) {
            null
        }
    }

    fun clear(context: Context) {
        context.getSharedPreferences(
            PREFS_NAME,
            Context.MODE_PRIVATE
        ).edit()
            .clear()
            .apply()
    }
}
