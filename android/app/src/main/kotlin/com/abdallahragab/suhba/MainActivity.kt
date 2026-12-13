package com.abdallahragab.suhba

import android.content.ActivityNotFoundException
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.provider.Settings
import android.view.WindowManager
import com.google.android.play.core.appupdate.AppUpdateManagerFactory
import com.google.android.play.core.install.model.UpdateAvailability
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// The activity shares its engine with the audio service, so a reading goes on
// with the screen off.
class MainActivity : AudioServiceActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Android 12+ fades its launch screen out over the app's first frame.
        // That frame is the opening screen, which draws the same mark in the
        // same place (lib/app/opening/opening_cover.dart), so the launch
        // screen leaves at once instead: no dimming between the two.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            splashScreen.setOnExitAnimationListener { view -> view.remove() }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // The screen stays on while a film plays (lib/features/films).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "suhba/screen")
            .setMethodCallHandler { call, result ->
                val flag = WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                if (call.arguments == true) window.addFlags(flag) else window.clearFlags(flag)
                result.success(null)
            }
        // A newer version in Google Play (lib/features/app_update).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "suhba/update")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "availableVersionCode" -> availableVersionCode(result)
                    "openStorePage" -> result.success(openStorePage())
                    else -> result.notImplemented()
                }
            }
        // Touch feedback (lib/core/feedback/haptics.dart).
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "suhba/haptics")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "play" -> result.success(vibrate(call.arguments as? String))
                    "phoneAllows" -> result.success(phoneAllowsTouchFeedback())
                    else -> result.notImplemented()
                }
            }
    }

    /**
     * The version code of a newer version in Google Play, or null. The Play
     * Store app does the looking, so this needs no Internet permission.
     */
    private fun availableVersionCode(result: MethodChannel.Result) {
        AppUpdateManagerFactory.create(applicationContext).appUpdateInfo
            .addOnSuccessListener { info ->
                val available =
                    info.updateAvailability() == UpdateAvailability.UPDATE_AVAILABLE
                result.success(if (available) info.availableVersionCode() else null)
            }
            // Not installed from Google Play, or Play cannot be reached.
            .addOnFailureListener { error ->
                result.error("unavailable", error.message, null)
            }
    }

    /** The app's page in the Play Store app, or in the browser without it. */
    private fun openStorePage(): Boolean {
        for (page in listOf(
            "market://details?id=$packageName",
            "https://play.google.com/store/apps/details?id=$packageName",
        )) {
            try {
                startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(page)))
                return true
            } catch (e: ActivityNotFoundException) {
                continue
            }
        }
        return false
    }

    private fun vibrator(): Vibrator? {
        val vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            (getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager)?.defaultVibrator
        } else {
            @Suppress("DEPRECATION")
            getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
        }
        return vibrator?.takeIf { it.hasVibrator() }
    }

    /** Plays one short effect; false when the phone cannot. */
    private fun vibrate(kind: String?): Boolean {
        val vibrator = vibrator() ?: return false
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                val effect = when (kind) {
                    "selection" -> VibrationEffect.EFFECT_TICK
                    "heavy" -> VibrationEffect.EFFECT_HEAVY_CLICK
                    else -> VibrationEffect.EFFECT_CLICK
                }
                // A phone without this effect would stand in one of its own,
                // often too short for its motor to be felt.
                val missing = Build.VERSION.SDK_INT >= Build.VERSION_CODES.R &&
                    vibrator.areAllEffectsSupported(effect) == Vibrator.VIBRATION_EFFECT_SUPPORT_NO
                if (!missing) {
                    vibrator.vibrate(VibrationEffect.createPredefined(effect))
                    return true
                }
            }
            val length = when (kind) {
                "selection" -> 20L
                "heavy" -> 45L
                else -> 30L
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator.vibrate(
                    VibrationEffect.createOneShot(length, VibrationEffect.DEFAULT_AMPLITUDE)
                )
            } else {
                @Suppress("DEPRECATION")
                vibrator.vibrate(length)
            }
            true
        } catch (e: RuntimeException) {
            false
        }
    }

    /** Android drops short vibrations while the phone's own touch feedback is off. */
    private fun phoneAllowsTouchFeedback(): Boolean =
        vibrator() != null &&
            Settings.System.getInt(contentResolver, "haptic_feedback_enabled", 1) != 0 &&
            Settings.System.getInt(contentResolver, "vibrate_on", 1) != 0
}
