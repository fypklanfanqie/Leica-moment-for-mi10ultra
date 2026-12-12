package org.haotian.leicaport;

import android.content.Context;
import android.media.AudioAttributes;
import android.os.Build;
import android.os.SystemClock;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.provider.Settings;
import android.util.Log;
import android.view.HapticFeedbackConstants;
import android.view.View;

/** CAS public-API counterpart to the upstream palette Haptics.click contract. */
public final class CasHaptics {
    private static final String TAG = "CasHaptics";
    private static final long MIN_INTERVAL_MS = 60;
    private static long last = -MIN_INTERVAL_MS;
    private static final AudioAttributes TOUCH = new AudioAttributes.Builder()
            .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
            .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
            .build();

    private CasHaptics() {}

    private static synchronized boolean claim(Context context) {
        if (context == null || !"cas".equals(Build.DEVICE)) return false;
        try {
            if (Settings.System.getInt(context.getContentResolver(),
                    Settings.System.HAPTIC_FEEDBACK_ENABLED, 1) == 0) return false;
            long now = SystemClock.uptimeMillis();
            if (now - last < MIN_INTERVAL_MS) return false;
            last = now;
            return true;
        } catch (RuntimeException failure) {
            Log.d(TAG, "Haptic setting unavailable", failure);
            return false;
        }
    }

    /** Keep the upstream View and system settings gates and CLOCK_TICK first. */
    public static void click(View view) {
        if (view == null || !view.isHapticFeedbackEnabled()) return;
        Context context = view.getContext();
        if (!claim(context)) return;
        try {
            if (view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)) {
                Log.d(TAG, "view CLOCK_TICK accepted");
                return;
            }
        } catch (RuntimeException | LinkageError failure) {
            Log.d(TAG, "View haptic unavailable", failure);
        }
        vibrate(context, VibrationEffect.EFFECT_TICK, "view fallback");
    }

    /** Called at the existing native camera event dispatcher, before OEM APIs. */
    public static void perform(Context context, String action) {
        if (action == null) return;
        final int effect;
        switch (action) {
            case "MODESWITCH":
            case "EDITMODELIST":
            case "SWITCHCAMERA":
            case "IMAGEPRINT":
            case "SWITCHFILTER":
            case "ZOOMPANELPOP":
            case "COLOR_PICKER":
            case "TOP_EDITOR_LONG_CLICK_ENTER":
                effect = VibrationEffect.EFFECT_CLICK;
                break;
            case "ZOOMNORMAL":
            case "ZOOMLIGHTMM":
            case "ZOOMNORMALMM":
            case "SCALELIGHTMM":
            case "SCALENORMALMM":
            case "BURSTCAPTURE":
            case "BOKEHADJUST":
            case "HW_RING_ADJUST":
                effect = VibrationEffect.EFFECT_TICK;
                break;
            default:
                // SNAPCLICK/DELAYSNAPCLICK already use the upstream View hook.
                // EVCHANGE is deliberately silent in both original strategies.
                return;
        }
        if (claim(context)) vibrate(context, effect, action);
    }

    private static void vibrate(Context context, int effect, String action) {
        try {
            Vibrator vibrator = context.getSystemService(Vibrator.class);
            if (vibrator == null || !vibrator.hasVibrator()) return;
            vibrator.vibrate(VibrationEffect.createPredefined(effect), TOUCH);
            Log.d(TAG, action + " effect=" + effect + " requested");
        } catch (RuntimeException | LinkageError failure) {
            Log.d(TAG, "Haptic unavailable: " + action, failure);
        }
    }
}
