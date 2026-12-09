package org.haotian.leicaport;

import android.content.Context;
import android.graphics.Bitmap;
import android.os.SystemClock;
import android.util.Log;
import java.io.File;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.Collections;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;

/** Narrow cas adapter for the supplied APK's complete portable ONNX pipeline. */
public final class CasOrtSupport {
    private static final String TAG = "CasOrt";
    private static volatile Context context;
    private static volatile int lastProgress = -1;
    private static volatile boolean pinnedEnabled;
    private static volatile boolean pinnedCheck;
    private static final AtomicLong fillNanos = new AtomicLong();
    private static final AtomicLong runNanos = new AtomicLong();
    private static final AtomicLong outputNanos = new AtomicLong();
    private static final AtomicLong tileCount = new AtomicLong();
    private static final AtomicLong comparedTiles = new AtomicLong();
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
        fillNanos.set(0);
        runNanos.set(0);
        outputNanos.set(0);
        tileCount.set(0);
        comparedTiles.set(0);
        try {
            if (bitmap == null || bitmap.isRecycled() || !bitmap.isMutable()
                    || bitmap.getConfig() != Bitmap.Config.ARGB_8888) {
                throw new IllegalArgumentException("mutable ARGB_8888 bitmap required");
            }
            Context app = appContext();
            pinnedCheck = hasFlag(app, "ort_pinned_check.flag");
            pinnedEnabled = pinnedCheck || !hasFlag(app, "ort_pinned_off.flag");
            Log.i(TAG, "CPU_MODEL_START size=" + bitmap.getWidth() + "x" + bitmap.getHeight()
                    + " lux=" + lux + " cct=" + cct);
            // Reflection keeps Java compilation independent of imported smali classes.
            Class<?> executor = Class.forName("org.haotian.leicaport.cpu.StyleOrtExecutor");
            Method apply = executor.getMethod("apply", Context.class, Bitmap.class, int.class, int.class);
            boolean ok = Boolean.TRUE.equals(apply.invoke(null, app, bitmap, lux, cct));
            Log.i(TAG, (ok ? "CPU_MODEL_OK" : "CPU_MODEL_FAILED")
                    + " elapsedMs=" + (SystemClock.elapsedRealtime() - started));
            Log.i(TAG, "COLORFIX_TIMING tiles=" + tileCount.get()
                    + " fillMs=" + fillNanos.get() / 1000000L
                    + " runMs=" + runNanos.get() / 1000000L
                    + " outputMs=" + outputNanos.get() / 1000000L
                    + " comparedTiles=" + comparedTiles.get()
                    + " pinnedRequested=" + pinnedEnabled);
            return ok;
        } catch (Throwable failure) {
            Throwable cause = failure.getCause() == null ? failure : failure.getCause();
            Log.e(TAG, "CPU_MODEL_FAILED elapsedMs=" + (SystemClock.elapsedRealtime() - started), cause);
            return false;
        }
    }

    /** No monitor: apply holds this class's monitor while a second tile worker may run. */
    public static void tilePhase(int phase, long nanos) {
        if (phase == 0) fillNanos.addAndGet(nanos);
        else if (phase == 1) runNanos.addAndGet(nanos);
        else if (phase == 2) {
            outputNanos.addAndGet(nanos);
            long done = tileCount.incrementAndGet();
            CasProgressNotification.update((int) Math.min(90L, 40L + done * 50L / 48L),
                    "Color correction " + done + "/48");
        }
    }

    /** One public-API tensor pair per row worker, used for its eight tile columns. */
    public static Object[] preparePinned(Object environment, Object session, FloatBuffer input) {
        if (!pinnedEnabled) return null;
        Object inputTensor = null;
        Object outputTensor = null;
        try {
            Class<?> tensor = Class.forName("ai.onnxruntime.OnnxTensor");
            Class<?> env = Class.forName("ai.onnxruntime.OrtEnvironment");
            Method create = tensor.getMethod("createTensor", env, FloatBuffer.class, long[].class);
            Method run = session.getClass().getMethod("run", Map.class, Map.class);
            Method originalRun = session.getClass().getMethod("run", Map.class);
            input.position(0);
            input.limit(6 * 544 * 544);
            inputTensor = create.invoke(null, environment, input, new long[]{1, 6, 544, 544});
            FloatBuffer output = ByteBuffer.allocateDirect(3 * 544 * 544 * 4)
                    .order(ByteOrder.nativeOrder()).asFloatBuffer();
            outputTensor = create.invoke(null, environment, output, new long[]{1, 3, 544, 544});
            Log.i(TAG, "PINNED_ROW_READY check=" + pinnedCheck);
            return new Object[]{run, Collections.singletonMap("x6", inputTensor),
                    Collections.singletonMap("y", outputTensor), inputTensor, outputTensor,
                    output, originalRun};
        } catch (Throwable failure) {
            closeTensor(outputTensor);
            closeTensor(inputTensor);
            Log.w(TAG, "PINNED_SETUP_FAILED; using original output API", failure);
            if (pinnedCheck) throw new IllegalStateException("Pinned comparison setup failed", failure);
            return null;
        }
    }

    /** The result does not own caller-supplied pinned tensors; the worker closes them. */
    public static FloatBuffer runPinned(Object[] state, Object session, int y, int x) throws Exception {
        Object result = null;
        try {
            FloatBuffer output = (FloatBuffer) state[5];
            output.clear();
            result = ((Method) state[0]).invoke(session, state[1], state[2]);
            if (pinnedCheck) {
                if (Boolean.TRUE.equals(result.getClass().getMethod("isResultOwner", int.class)
                        .invoke(result, 0)))
                    throw new IllegalStateException("Result unexpectedly owns the pinned tensor");
                comparePinned(state, session, output, y, x);
            }
            return output;
        } finally {
            closeTensor(result);
        }
    }

    private static void comparePinned(Object[] state, Object session, FloatBuffer output,
                                      int y, int x) throws Exception {
        Object referenceResult = null;
        try {
            referenceResult = ((Method) state[6]).invoke(session, state[1]);
            Object referenceTensor = referenceResult.getClass().getMethod("get", int.class)
                    .invoke(referenceResult, 0);
            FloatBuffer reference = (FloatBuffer) referenceTensor.getClass()
                    .getMethod("getFloatBuffer").invoke(referenceTensor);
            int count = 3 * 544 * 544;
            if (reference == null || reference.remaining() != count || output.remaining() != count)
                throw new IllegalStateException("Pinned output shape differs from original");
            for (int i = 0; i < count; i++) {
                if (Float.floatToRawIntBits(output.get(i)) != Float.floatToRawIntBits(reference.get(i))) {
                    Log.e(TAG, "PINNED_COMPARE_FAILED y=" + y + " x=" + x + " index=" + i);
                    throw new IllegalStateException("Pinned output differs from original at " + i);
                }
            }
            comparedTiles.incrementAndGet();
            Log.i(TAG, "PINNED_COMPARE_OK y=" + y + " x=" + x + " floats=" + count);
        } finally {
            closeTensor(referenceResult);
        }
    }

    public static void closePinned(Object[] state) {
        if (state != null) {
            closeTensor(state[4]);
            closeTensor(state[3]);
        }
    }

    private static void closeTensor(Object value) {
        if (value != null) {
            try { ((AutoCloseable) value).close(); }
            catch (Exception failure) { Log.w(TAG, "ORT tensor/result close failed", failure); }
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
