package org.haotian.leicaport;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.SystemClock;
import android.util.Log;
import java.io.File;
import java.lang.reflect.Method;

/** Narrow cas adapter for the supplied APK's complete portable ONNX pipeline. */
public final class CasOrtSupport {
    private static final String TAG = "CasOrt";
    private static volatile Context context;
    private static volatile int lastProgress = -1;
    private CasOrtSupport() {}

    public static void setContext(Context value) {
        if (value != null) context = value.getApplicationContext();
    }

    private static Context appContext() throws Exception {
        Context value = context;
        if (value == null) {
            Class<?> thread = Class.forName("android.app.ActivityThread");
            value = (Context) thread.getMethod("currentApplication").invoke(null);
            if (value == null) throw new IllegalStateException("application context unavailable");
            context = value.getApplicationContext();
        }
        return context;
    }

    /** Blocks for real model execution; false means the source must be preserved. */
    public static synchronized boolean apply(Bitmap bitmap, int lux, int cct) {
        long started = SystemClock.elapsedRealtime();
        lastProgress = -1;
        try {
            if (bitmap == null || bitmap.isRecycled() || !bitmap.isMutable()
                    || bitmap.getConfig() != Bitmap.Config.ARGB_8888) {
                throw new IllegalArgumentException("mutable ARGB_8888 bitmap required");
            }
            Context app = appContext();
            Log.i(TAG, "CPU_MODEL_START size=" + bitmap.getWidth() + "x" + bitmap.getHeight()
                    + " lux=" + lux + " cct=" + cct);
            // Reflection keeps Java compilation independent of imported smali classes.
            Class<?> executor = Class.forName("org.haotian.leicaport.cpu.StyleOrtExecutor");
            Method apply = executor.getMethod("apply", Context.class, Bitmap.class, int.class, int.class);
            boolean ok = Boolean.TRUE.equals(apply.invoke(null, app, bitmap, lux, cct));
            Log.i(TAG, (ok ? "CPU_MODEL_OK" : "CPU_MODEL_FAILED")
                    + " elapsedMs=" + (SystemClock.elapsedRealtime() - started));
            return ok;
        } catch (Throwable failure) {
            Throwable cause = failure.getCause() == null ? failure : failure.getCause();
            Log.e(TAG, "CPU_MODEL_FAILED elapsedMs=" + (SystemClock.elapsedRealtime() - started), cause);
            return false;
        }
    }

    public static boolean hasFlag(Context app, String name) {
        // These developer switches change the model's input or use a vendor NNAPI
        // path. Keep the supplied pipeline's mask/orientation and the CPU route.
        if ("ort_mask_off.flag".equals(name) || "ort_rot_cw.flag".equals(name)
                || "ort_nnapi_on.flag".equals(name)) return false;
        try {
            if (app == null) app = appContext();
            File external = app.getExternalFilesDir(null);
            return external != null && new File(external, name).isFile();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void progress(int percent) {
        int step = Math.max(0, Math.min(100, percent));
        if (step == lastProgress) return;
        lastProgress = step;
        Log.i(TAG, "CPU_MODEL_PROGRESS percent=" + step);
    }
}
