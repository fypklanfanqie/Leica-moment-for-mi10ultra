package org.cas.cameraprobe;

import android.Manifest;
import android.annotation.TargetApi;
import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.graphics.ImageFormat;
import android.graphics.Rect;
import android.hardware.Camera;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraExtensionCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.CaptureResult;
import android.hardware.camera2.params.BlackLevelPattern;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;
import android.util.Range;
import android.util.Size;
import android.util.SizeF;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.TimeZone;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/** Camera2 inventory, with optional bounded open/close probes. No capture sessions. */
public final class MainActivity extends Activity {
    private static final int REQUEST_CAMERA = 10;
    private static final int REQUEST_SAVE = 11;
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private TextView status;
    private Button detectButton;
    private Button saveButton;
    private Button copyButton;
    private String reportJson;
    private String pendingSaveJson;
    private boolean busy;
    private volatile boolean activityResumed;
    private volatile AuxOpenState activeAuxOpen;

    @Override public void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        if (Build.VERSION.SDK_INT >= 27) setTurnScreenOn(true);
        ScrollView scroll = new ScrollView(this);
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        int padding = dp(20);
        content.setPadding(padding, padding, padding, padding);
        scroll.addView(content);
        setContentView(scroll);
        addText(content, "小米 10 至尊纪念版\n相机能力检测", 24);
        addText(content, "仅检测，尚未完成拍照适配。", 19);
        addText(content, "本工具免 Root，仅收集系统版本、相机/编辑器版本和当前应用可见的 Camera2 能力。不会拍照、联网或读取账号、IMEI、序列号、照片。", 16);
        addText(content, "目标机型代号：cas。其他机型也可检测，但报告不代表已获得徕卡一瞬、M9 或系统相机支持。", 16);
        detectButton = addButton(content, "授权并检测", view -> requestDetection());
        saveButton = addButton(content, "保存 JSON 报告", view -> saveReport());
        copyButton = addButton(content, "复制报告", view -> copyReport());
        status = addText(content, "点击“授权并检测”开始。检测仅查询能力，不会打开相机预览。", 15);
        status.setTextIsSelectable(true);
        updateButtons();
        if (getIntent().getBooleanExtra("auto_detect", false)) requestDetection();
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private TextView addText(LinearLayout parent, String text, int size) {
        TextView label = new TextView(this);
        label.setText(text);
        label.setTextSize(size);
        label.setPadding(0, dp(8), 0, dp(12));
        parent.addView(label, new LinearLayout.LayoutParams(-1, -2));
        return label;
    }

    private Button addButton(LinearLayout parent, String text, View.OnClickListener listener) {
        Button button = new Button(this);
        button.setText(text);
        button.setAllCaps(false);
        button.setMinHeight(dp(48));
        button.setOnClickListener(listener);
        parent.addView(button, new LinearLayout.LayoutParams(-1, -2));
        return button;
    }

    private void updateButtons() {
        detectButton.setEnabled(!busy);
        saveButton.setEnabled(!busy && reportJson != null);
        copyButton.setEnabled(!busy && reportJson != null);
    }

    private void requestDetection() {
        if (checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED) {
            startDetection();
        } else {
            requestPermissions(new String[]{Manifest.permission.CAMERA}, REQUEST_CAMERA);
        }
    }

    @Override public void onRequestPermissionsResult(int code, String[] permissions, int[] results) {
        super.onRequestPermissionsResult(code, permissions, results);
        if (code == REQUEST_CAMERA) {
            if (results.length > 0 && results[0] == PackageManager.PERMISSION_GRANTED) {
                startDetection();
            } else {
                status.setText("未获得相机权限，尚未检测。请允许相机权限后重试；若系统不再弹窗，可在设置 → 应用 → 本工具 → 权限中允许相机。不会拍照或读取照片。");
            }
        }
    }

    private void startDetection() {
        if (busy) return;
        busy = true;
        updateButtons();
        status.setText(getIntent().getBooleanExtra("probe_aux_api", false)
                ? "正在检测已知副摄 ID 2/3/4/5，请保持本工具在前台。每个镜头仅短暂打开并关闭，不预览、不拍照。"
                : "正在后台检测，请稍候……\n不会创建预览或拍摄会话。");
        worker.execute(() -> {
            try {
                JSONObject report = collectReport();
                String json = report.toString(2);
                java.io.File directory = getExternalFilesDir(null);
                if (directory != null) {
                    try (OutputStream output = new java.io.FileOutputStream(new java.io.File(directory, "cas-camera-report.json"))) {
                        output.write(json.getBytes(StandardCharsets.UTF_8));
                    }
                }
                JSONArray cameras = report.optJSONArray("cameras");
                int count = cameras == null ? 0 : cameras.length();
                String summary = "检测完成，应用可见相机 ID 数量：" + count
                        + "\n设备：" + Build.MODEL + "（" + Build.DEVICE + "）"
                        + "\nAndroid " + Build.VERSION.RELEASE + " / API " + Build.VERSION.SDK_INT
                        + "\n" + ("cas".equals(Build.DEVICE) ? "机型代号符合目标 cas。" : "此设备代号不是 cas；已保留真实检测结果。")
                        + "\n\n请保存 JSON 报告。各字段读取失败会单独记录；未列出的镜头可能被系统限制，不能据此断言硬件不存在。"
                        + "\n\n本报告仅包含能力声明，尚未验证预览、拍摄、镜头切换或徕卡效果。";
                if (report.has("cameraListError")) summary += "\n\n读取相机列表失败，详见报告中的 cameraListError。";
                final String finalSummary = summary;
                runOnUiThread(() -> {
                    if (isDestroyed()) return;
                    reportJson = json;
                    busy = false;
                    status.setText(finalSummary);
                    updateButtons();
                });
            } catch (Exception | LinkageError failure) {
                runOnUiThread(() -> {
                    if (isDestroyed()) return;
                    busy = false;
                    status.setText("检测未完成：" + errorText(failure) + "\n可重新检测。");
                    updateButtons();
                });
            }
        });
    }

    private void saveReport() {
        if (reportJson == null) return;
        pendingSaveJson = reportJson;
        Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("application/json");
        intent.putExtra(Intent.EXTRA_TITLE, "cas-camera-report.json");
        try {
            startActivityForResult(intent, REQUEST_SAVE);
        } catch (RuntimeException failure) {
            pendingSaveJson = null;
            status.setText("无法打开系统保存界面：" + errorText(failure) + "\n可尝试复制报告。");
        }
    }

    @Override public void onActivityResult(int code, int result, Intent data) {
        super.onActivityResult(code, result, data);
        if (code != REQUEST_SAVE) return;
        String snapshot = pendingSaveJson;
        pendingSaveJson = null;
        if (result != RESULT_OK || data == null || data.getData() == null) return;
        if (snapshot == null) snapshot = reportJson;
        if (snapshot == null) {
            status.setText("界面重建后报告已丢失，请重新检测并保存。");
            return;
        }
        final String json = snapshot;
        final Uri uri = data.getData();
        busy = true;
        updateButtons();
        status.setText("正在保存报告……");
        worker.execute(() -> {
            String message;
            try (OutputStream output = getContentResolver().openOutputStream(uri, "wt")) {
                if (output == null) throw new java.io.IOException("系统未提供文件写入流");
                output.write(json.getBytes(StandardCharsets.UTF_8));
                output.flush();
                message = "报告已保存。\n仅检测，尚未完成拍照适配。";
            } catch (Exception failure) {
                message = "报告保存失败：" + errorText(failure) + "\n可以重新保存或复制报告。";
            }
            final String finalMessage = message;
            runOnUiThread(() -> {
                if (isDestroyed()) return;
                busy = false;
                status.setText(finalMessage);
                updateButtons();
            });
        });
    }

    private void copyReport() {
        if (reportJson == null) return;
        try {
            ClipboardManager clipboard = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            if (clipboard == null) throw new IllegalStateException("剪贴板不可用");
            clipboard.setPrimaryClip(ClipData.newPlainText("cas 相机能力报告", reportJson));
            Toast.makeText(this, "报告已复制", Toast.LENGTH_SHORT).show();
        } catch (RuntimeException failure) {
            status.setText("无法复制报告：" + errorText(failure) + "\n请使用“保存 JSON 报告”。");
        }
    }

    @Override protected void onResume() {
        super.onResume();
        activityResumed = true;
    }

    @Override protected void onPause() {
        activityResumed = false;
        AuxOpenState active = activeAuxOpen;
        if (active != null) active.cancel("Activity left foreground");
        super.onPause();
    }

    @Override protected void onDestroy() {
        worker.shutdown();
        super.onDestroy();
    }

    private JSONObject collectReport() throws Exception {
        JSONObject report = new JSONObject();
        report.put("schemaVersion", 1);
        report.put("toolVersion", "0.2.0");
        boolean probeAux = getIntent().getBooleanExtra("probe_aux_api", false);
        report.put("purpose", probeAux
                ? "Camera2 capability inventory plus foreground open/close checks for known cas IDs 2/3/4/5; no preview or capture"
                : "Camera2 capability inventory; not a completed camera port");
        SimpleDateFormat timestamp = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'", Locale.ROOT);
        timestamp.setTimeZone(TimeZone.getTimeZone("UTC"));
        report.put("generatedAtUtc", timestamp.format(new Date()));
        report.put("cameraPermissionGranted", checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED);
        report.put("captureTestPerformed", false);
        report.put("compatibilityVerified", false);
        report.put("auxApiOpenTestRequested", probeAux);
        report.put("legacyApiOpenTestPerformed", getIntent().getBooleanExtra("probe_legacy_api", false));
        report.put("legacyApiTestIndices", getIntent().getBooleanExtra("probe_legacy_api", false)
                ? new JSONArray(new int[]{2, 3, 4}) : new JSONArray());
        JSONObject device = new JSONObject();
        device.put("device", Build.DEVICE);
        device.put("model", Build.MODEL);
        device.put("manufacturer", Build.MANUFACTURER);
        device.put("brand", Build.BRAND);
        device.put("product", Build.PRODUCT);
        device.put("board", Build.BOARD);
        device.put("hardware", Build.HARDWARE);
        device.put("supportedAbis", value(Build.SUPPORTED_ABIS));
        device.put("sdkInt", Build.VERSION.SDK_INT);
        device.put("androidRelease", Build.VERSION.RELEASE);
        device.put("display", Build.DISPLAY);
        device.put("incremental", Build.VERSION.INCREMENTAL);
        device.put("securityPatch", Build.VERSION.SECURITY_PATCH);
        device.put("expectedCodename", "cas");
        device.put("codenameMatchesExpected", "cas".equals(Build.DEVICE));
        report.put("device", device);
        report.put("oemProperties", readOemProperties());
        JSONObject packages = new JSONObject();
        for (String name : new String[]{"com.android.camera", "com.miui.mediaeditor", "com.miui.gallery"}) {
            JSONObject info = new JSONObject();
            try {
                PackageInfo installed = getPackageManager().getPackageInfo(name, 0);
                info.put("installed", true);
                info.put("versionName", value(installed.versionName));
                info.put("versionCode", installed.getLongVersionCode());
            } catch (PackageManager.NameNotFoundException missing) {
                info.put("installed", false);
            } catch (RuntimeException failure) {
                info.put("error", errorText(failure));
            }
            packages.put(name, info);
        }
        report.put("packages", packages);
        JSONArray cameras = new JSONArray();
        report.put("cameras", cameras);
        CameraManager manager = (CameraManager) getSystemService(Context.CAMERA_SERVICE);
        try {
            if (manager == null) throw new IllegalStateException("CameraManager unavailable");
            String[] ids = manager.getCameraIdList();
            report.put("visibleCameraIds", value(ids));
            for (String id : ids) {
                JSONObject camera = new JSONObject();
                camera.put("id", id);
                cameras.put(camera);
                try {
                    inspectCamera(camera, manager.getCameraCharacteristics(id));
                } catch (Exception | LinkageError failure) {
                    camera.put("error", errorText(failure));
                }
                if (Build.VERSION.SDK_INT >= 31) {
                    read(camera, "extensions", () -> ExtensionApi31.inspect(manager, id));
                } else {
                    JSONObject extensions = new JSONObject();
                    extensions.put("availableOnThisApi", false);
                    extensions.put("requiredApi", 31);
                    camera.put("extensions", extensions);
                }
            }
        } catch (Exception | LinkageError failure) {
            report.put("cameraListError", errorText(failure));
        }
        if (getIntent().getBooleanExtra("probe_legacy_api", false)) {
            report.put("legacyApiCameras", inspectLegacyCameras());
            report.put("legacyApiProbeNote", "Each legacy Camera API index is opened and immediately released; no preview or photo is created.");
        }
        if (probeAux) {
            report.put("auxApiCameras", inspectAuxCameras(manager));
        }
        JSONArray notes = new JSONArray();
        notes.put("The cameras array inventories IDs enumerated to this ordinary application; OEM restrictions can hide auxiliary cameras.");
        if (probeAux) {
            notes.put("auxApiCameras separately checks only known cas Camera2 IDs 2/3/4/5, including IDs absent from enumeration. Each open/close check has a 4-second deadline and requires this activity to stay resumed.");
            notes.put("Auxiliary checks create no preview or capture session and take no photos. Checks stop if a pending open or close is unresolved; late callbacks immediately close their device.");
        }
        notes.put("Capability declarations do not verify preview, photo capture, lens switching, RAW quality or Leica algorithms.");
        notes.put("Extension support is queried without opening a camera or creating any session.");
        notes.put("Vendor key names are inventoried only; no private key values are read or written.");
        notes.put("No accounts, IMEI, serial numbers or photos are collected. This application has no Internet permission.");
        report.put("notes", notes);
        return report;
    }

    private static final class AuxOpenState {
        final CountDownLatch outcome = new CountDownLatch(1);
        final CountDownLatch closed = new CountDownLatch(1);
        CameraDevice device;
        boolean cancelled;
        boolean openSucceeded;
        String error;
        Integer cameraError;

        synchronized void cancel(String reason) {
            cancelled = true;
            if (error == null) error = reason;
            if (device != null) device.close();
            outcome.countDown();
        }
    }

    private JSONArray inspectAuxCameras(CameraManager manager) throws Exception {
        JSONArray results = new JSONArray();
        String stopReason = null;
        for (String id : new String[]{"2", "3", "4", "5"}) {
            JSONObject item = new JSONObject();
            results.put(item);
            item.put("id", id);
            item.put("openAttempted", false);
            item.put("openSucceeded", false);
            item.put("previewCreated", false);
            item.put("capturePerformed", false);
            if (stopReason != null || !activityResumed || manager == null) {
                item.put("skipped", true);
                item.put("openError", stopReason != null ? stopReason
                        : manager == null ? "CameraManager unavailable" : "Activity is not in foreground");
                continue;
            }
            try {
                CameraCharacteristics characteristics = manager.getCameraCharacteristics(id);
                item.put("characteristicsSucceeded", true);
                read(item, "focalLengthsMm", () -> characteristics.get(CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS));
                read(item, "hardwareLevel", () -> labelled(characteristics.get(CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL), "level"));
                read(item, "physicalCameraIds", () -> sortedStrings(characteristics.getPhysicalCameraIds()));
                read(item, "facing", () -> labelled(characteristics.get(CameraCharacteristics.LENS_FACING), "facing"));
            } catch (Exception | LinkageError failure) {
                item.put("characteristicsSucceeded", false);
                item.put("characteristicsError", errorText(failure));
            }
            if (!activityResumed) {
                item.put("skipped", true);
                item.put("openError", "Activity left foreground before open");
                continue;
            }
            HandlerThread callbackThread = new HandlerThread("CasAuxOpen-" + id);
            callbackThread.start();
            Handler callbackHandler = new Handler(callbackThread.getLooper());
            AuxOpenState state = new AuxOpenState();
            activeAuxOpen = state;
            long started = SystemClock.elapsedRealtime();
            long deadline = started + 4000;
            boolean openSubmitted = false;
            try {
                synchronized (state) {
                    if (!activityResumed || state.cancelled) {
                        state.cancel("Activity left foreground before open");
                    } else {
                        item.put("openAttempted", true);
                        manager.openCamera(id, new CameraDevice.StateCallback() {
                            @Override public void onOpened(CameraDevice camera) {
                                synchronized (state) {
                                    state.device = camera;
                                    state.openSucceeded = !state.cancelled && activityResumed;
                                    if (!state.openSucceeded && state.error == null)
                                        state.error = "Open completed after cancellation or while not foreground";
                                    camera.close();
                                    state.outcome.countDown();
                                }
                            }
                            @Override public void onDisconnected(CameraDevice camera) {
                                synchronized (state) {
                                    state.device = camera;
                                    if (state.error == null) state.error = "Camera disconnected";
                                    camera.close();
                                    state.outcome.countDown();
                                }
                            }
                            @Override public void onError(CameraDevice camera, int error) {
                                synchronized (state) {
                                    state.device = camera;
                                    state.cameraError = error;
                                    state.error = "CameraDevice.StateCallback error " + error;
                                    camera.close();
                                    state.outcome.countDown();
                                }
                            }
                            @Override public void onClosed(CameraDevice camera) {
                                synchronized (state) { state.device = null; }
                                state.closed.countDown();
                                callbackThread.quitSafely();
                            }
                        }, callbackHandler);
                        openSubmitted = true;
                    }
                }
                long remaining = Math.max(0, deadline - SystemClock.elapsedRealtime());
                if (!state.outcome.await(remaining, TimeUnit.MILLISECONDS))
                    state.cancel("Open callback timed out after 4000 ms");
                if (openSubmitted) {
                    remaining = Math.max(0, deadline - SystemClock.elapsedRealtime());
                    boolean released = state.closed.await(remaining, TimeUnit.MILLISECONDS);
                    item.put("released", released);
                    if (!released) {
                        state.cancel("Open/close did not finish within 4000 ms");
                        stopReason = "Previous camera open/close remains unresolved; not opening another camera";
                        item.put("cleanupPending", true);
                    }
                }
            } catch (InterruptedException failure) {
                Thread.currentThread().interrupt();
                state.cancel("Probe interrupted");
                stopReason = "Probe interrupted; not opening another camera";
            } catch (Exception | LinkageError failure) {
                state.cancel(errorText(failure));
            } finally {
                activeAuxOpen = null;
                if (openSubmitted && state.closed.getCount() != 0) {
                    state.cancel("Camera release is pending");
                    stopReason = "Previous camera open/close remains unresolved; not opening another camera";
                    item.put("released", false);
                    item.put("cleanupPending", true);
                }
                synchronized (state) {
                    item.put("openSucceeded", state.openSucceeded);
                    item.put("foregroundAtCompletion", activityResumed);
                    if (state.error != null) item.put("openError", state.error);
                    if (state.cameraError != null) item.put("cameraErrorCode", state.cameraError);
                }
                item.put("elapsedMs", SystemClock.elapsedRealtime() - started);
                // An unresolved request must retain its callback looper so a
                // late onOpened can close the device. Do not open the next ID.
                if (!openSubmitted || state.closed.getCount() == 0) callbackThread.quitSafely();
            }
        }
        return results;
    }

    private JSONArray inspectLegacyCameras() throws Exception {
        JSONArray results = new JSONArray();
        try {
            int count = Camera.getNumberOfCameras();
            for (int index : new int[]{2, 3, 4}) {
                JSONObject item = new JSONObject();
                item.put("api1Index", index);
                item.put("reportedCameraCount", count);
                if (index >= count) {
                    item.put("openSucceeded", false);
                    item.put("openError", "index is outside Camera.getNumberOfCameras() result");
                    results.put(item);
                    continue;
                }
                try {
                    Camera.CameraInfo info = new Camera.CameraInfo();
                    Camera.getCameraInfo(index, info);
                    item.put("facing", info.facing == Camera.CameraInfo.CAMERA_FACING_BACK ? "BACK"
                            : info.facing == Camera.CameraInfo.CAMERA_FACING_FRONT ? "FRONT" : "EXTERNAL_OR_UNKNOWN");
                    item.put("orientationDegrees", info.orientation);
                } catch (RuntimeException | LinkageError failure) {
                    item.put("infoError", errorText(failure));
                }
                Camera camera = null;
                try {
                    camera = Camera.open(index);
                    item.put("openSucceeded", camera != null);
                    if (camera == null) item.put("openError", "Camera.open returned null");
                } catch (RuntimeException | LinkageError failure) {
                    item.put("openSucceeded", false);
                    item.put("openError", errorText(failure));
                } finally {
                    if (camera != null) {
                        try {
                            camera.release();
                            item.put("released", true);
                        } catch (RuntimeException | LinkageError failure) {
                            item.put("released", false);
                            item.put("releaseError", errorText(failure));
                        }
                    }
                }
                results.put(item);
            }
        } catch (RuntimeException | LinkageError failure) {
            JSONObject error = new JSONObject();
            try { error.put("enumerationError", errorText(failure)); } catch (Exception ignored) { }
            results.put(error);
        }
        return results;
    }

    private static void inspectCamera(JSONObject camera, CameraCharacteristics c) {
        read(camera, "facing", () -> labelled(c.get(CameraCharacteristics.LENS_FACING), "facing"));
        read(camera, "hardwareLevel", () -> labelled(c.get(CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL), "level"));
        read(camera, "capabilities", () -> capabilities(c.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES)));
        read(camera, "physicalCameraIds", () -> sortedStrings(c.getPhysicalCameraIds()));
        read(camera, "focalLengthsMm", () -> c.get(CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS));
        read(camera, "availableApertures", () -> c.get(CameraCharacteristics.LENS_INFO_AVAILABLE_APERTURES));
        read(camera, "sensorPhysicalSizeMm", () -> c.get(CameraCharacteristics.SENSOR_INFO_PHYSICAL_SIZE));
        read(camera, "sensorActiveArray", () -> c.get(CameraCharacteristics.SENSOR_INFO_ACTIVE_ARRAY_SIZE));
        read(camera, "sensorPixelArray", () -> c.get(CameraCharacteristics.SENSOR_INFO_PIXEL_ARRAY_SIZE));
        read(camera, "sensorOrientationDegrees", () -> c.get(CameraCharacteristics.SENSOR_ORIENTATION));
        read(camera, "sensorColorFilterArrangement", () -> labelled(c.get(CameraCharacteristics.SENSOR_INFO_COLOR_FILTER_ARRANGEMENT), "cfa"));
        read(camera, "sensorWhiteLevel", () -> c.get(CameraCharacteristics.SENSOR_INFO_WHITE_LEVEL));
        read(camera, "sensorBlackLevelPattern", () -> c.get(CameraCharacteristics.SENSOR_BLACK_LEVEL_PATTERN));
        read(camera, "rawCapability", () -> contains(c.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES), CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES_RAW));
        read(camera, "maxDigitalZoom", () -> c.get(CameraCharacteristics.SCALER_AVAILABLE_MAX_DIGITAL_ZOOM));
        if (Build.VERSION.SDK_INT >= 30) {
            read(camera, "zoomRatioRange", () -> ZoomApi30.range(c));
        } else {
            read(camera, "zoomRatioRange", () -> null);
            read(camera, "zoomRatioRangeNote", () -> "CONTROL_ZOOM_RATIO_RANGE requires API 30; see maxDigitalZoom.");
        }
        read(camera, "aeTargetFpsRanges", () -> c.get(CameraCharacteristics.CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES));
        read(camera, "exposureTimeRangeNs", () -> c.get(CameraCharacteristics.SENSOR_INFO_EXPOSURE_TIME_RANGE));
        read(camera, "sensitivityIsoRange", () -> c.get(CameraCharacteristics.SENSOR_INFO_SENSITIVITY_RANGE));
        read(camera, "maxAnalogSensitivityIso", () -> c.get(CameraCharacteristics.SENSOR_MAX_ANALOG_SENSITIVITY));
        read(camera, "streamConfigurations", () -> streams(c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP)));
        read(camera, "availableRequestKeys", () -> requestKeyNames(c.getAvailableCaptureRequestKeys(), false));
        read(camera, "availableSessionKeys", () -> requestKeyNames(c.getAvailableSessionKeys(), false));
        read(camera, "availablePhysicalCameraRequestKeys", () -> requestKeyNames(c.getAvailablePhysicalCameraRequestKeys(), false));
        read(camera, "vendorRequestKeyNames", () -> requestKeyNames(c.getAvailableCaptureRequestKeys(), true));
        read(camera, "vendorCharacteristicKeyNames", () -> characteristicKeyNames(c.getKeys(), true));
        read(camera, "vendorResultKeyNames", () -> resultKeyNames(c.getAvailableCaptureResultKeys(), true));
    }

    private static JSONObject streams(StreamConfigurationMap map) throws Exception {
        JSONObject result = new JSONObject();
        if (map == null) {
            result.put("available", false);
            return result;
        }
        result.put("available", true);
        int[] formats = map.getOutputFormats();
        result.put("availableOutputFormats", value(formats));
        JSONArray outputs = new JSONArray();
        result.put("outputs", outputs);
        int[] wanted = {ImageFormat.JPEG, ImageFormat.YUV_420_888, ImageFormat.RAW_SENSOR,
                ImageFormat.RAW10, ImageFormat.RAW12, ImageFormat.PRIVATE};
        String[] names = {"JPEG", "YUV_420_888", "RAW_SENSOR", "RAW10", "RAW12", "PRIVATE"};
        for (int i = 0; i < wanted.length; i++) {
            final int format = wanted[i];
            JSONObject output = new JSONObject();
            output.put("format", format);
            output.put("name", names[i]);
            boolean supported = contains(formats, format);
            output.put("supported", supported);
            if (supported) {
                read(output, "sizes", () -> map.getOutputSizes(format));
                read(output, "highResolutionSizes", () -> map.getHighResolutionOutputSizes(format));
            } else {
                output.put("sizes", new JSONArray());
            }
            outputs.put(output);
        }
        return result;
    }

    private static JSONObject readOemProperties() throws Exception {
        JSONObject result = new JSONObject();
        result.put("method", "Public ProcessBuilder; fixed /system/bin/getprop allowlist; no root");
        String[] names = {"ro.miui.ui.version.name", "ro.miui.ui.version.code", "ro.mi.os.version.name",
                "ro.mi.os.version.code", "ro.mi.os.version.incremental", "ro.miui.build.region"};
        for (String name : names) {
            read(result, name, () -> getProperty(name));
        }
        return result;
    }

    private static String getProperty(String name) throws Exception {
        Process process = new ProcessBuilder("/system/bin/getprop", name).redirectErrorStream(true).start();
        try {
            if (!process.waitFor(2, TimeUnit.SECONDS)) {
                process.destroyForcibly();
                throw new java.io.IOException("getprop timed out after 2 seconds");
            }
            ByteArrayOutputStream bytes = new ByteArrayOutputStream();
            try (InputStream input = process.getInputStream()) {
                byte[] buffer = new byte[256];
                int count;
                while (bytes.size() < 1024 && (count = input.read(buffer, 0, Math.min(buffer.length, 1024 - bytes.size()))) > 0) {
                    bytes.write(buffer, 0, count);
                }
            }
            String text = new String(bytes.toByteArray(), StandardCharsets.UTF_8).trim();
            if (process.exitValue() != 0) throw new java.io.IOException("getprop exit=" + process.exitValue());
            return text;
        } finally {
            process.destroy();
        }
    }

    @TargetApi(30)
    private static final class ZoomApi30 {
        static Object range(CameraCharacteristics c) {
            return c.get(CameraCharacteristics.CONTROL_ZOOM_RATIO_RANGE);
        }
    }

    /** Separate class keeps API 31-only symbols out of older Android execution paths. */
    @TargetApi(31)
    private static final class ExtensionApi31 {
        static JSONObject inspect(CameraManager manager, String id) throws Exception {
            JSONObject result = new JSONObject();
            result.put("availableOnThisApi", true);
            CameraExtensionCharacteristics c = manager.getCameraExtensionCharacteristics(id);
            List<Integer> supported = c.getSupportedExtensions();
            result.put("supportedExtensions", value(supported));
            JSONArray labels = new JSONArray();
            for (Integer mode : supported) {
                JSONObject item = new JSONObject();
                item.put("id", mode);
                item.put("name", extensionName(mode));
                labels.put(item);
            }
            result.put("supportedExtensionNames", labels);
            boolean automatic = supported.contains(CameraExtensionCharacteristics.EXTENSION_AUTOMATIC);
            JSONObject auto = new JSONObject();
            auto.put("supported", automatic);
            if (automatic) {
                read(auto, "jpegSizes", () -> c.getExtensionSupportedSizes(CameraExtensionCharacteristics.EXTENSION_AUTOMATIC, ImageFormat.JPEG));
                read(auto, "yuv420Sizes", () -> c.getExtensionSupportedSizes(CameraExtensionCharacteristics.EXTENSION_AUTOMATIC, ImageFormat.YUV_420_888));
            }
            result.put("automatic", auto);
            return result;
        }

        private static String extensionName(int mode) {
            switch (mode) {
                case CameraExtensionCharacteristics.EXTENSION_AUTOMATIC: return "AUTOMATIC";
                case CameraExtensionCharacteristics.EXTENSION_FACE_RETOUCH: return "FACE_RETOUCH";
                case CameraExtensionCharacteristics.EXTENSION_BOKEH: return "BOKEH";
                case CameraExtensionCharacteristics.EXTENSION_HDR: return "HDR";
                case CameraExtensionCharacteristics.EXTENSION_NIGHT: return "NIGHT";
                default: return "UNKNOWN_" + mode;
            }
        }
    }

    private interface ReadValue { Object get() throws Exception; }

    /** Each failed field is recorded without discarding its camera or the full report. */
    private static void read(JSONObject target, String name, ReadValue reader) {
        try {
            target.put(name, value(reader.get()));
        } catch (Exception | LinkageError failure) {
            try {
                JSONObject error = new JSONObject();
                error.put("error", errorText(failure));
                target.put(name, error);
            } catch (Exception ignored) { /* All field names here are fixed non-null strings. */ }
        }
    }

    private static Object value(Object object) throws Exception {
        if (object == null) return JSONObject.NULL;
        if (object instanceof JSONObject || object instanceof JSONArray || object instanceof String
                || object instanceof Boolean || object instanceof Number) return object;
        if (object instanceof Size) {
            Size size = (Size) object;
            return new JSONObject().put("width", size.getWidth()).put("height", size.getHeight());
        }
        if (object instanceof SizeF) {
            SizeF size = (SizeF) object;
            return new JSONObject().put("width", size.getWidth()).put("height", size.getHeight());
        }
        if (object instanceof Rect) {
            Rect rect = (Rect) object;
            return new JSONObject().put("left", rect.left).put("top", rect.top)
                    .put("right", rect.right).put("bottom", rect.bottom);
        }
        if (object instanceof Range<?>) {
            Range<?> range = (Range<?>) object;
            return new JSONObject().put("min", value(range.getLower())).put("max", value(range.getUpper()));
        }
        if (object instanceof BlackLevelPattern) {
            BlackLevelPattern pattern = (BlackLevelPattern) object;
            JSONArray rows = new JSONArray();
            for (int row = 0; row < 2; row++) {
                JSONArray columns = new JSONArray();
                for (int column = 0; column < 2; column++) columns.put(pattern.getOffsetForIndex(column, row));
                rows.put(columns);
            }
            return new JSONObject().put("rows2x2", rows);
        }
        if (object.getClass().isArray()) {
            JSONArray array = new JSONArray();
            int count = java.lang.reflect.Array.getLength(object);
            for (int i = 0; i < count; i++) array.put(value(java.lang.reflect.Array.get(object, i)));
            return array;
        }
        if (object instanceof Iterable<?>) {
            JSONArray array = new JSONArray();
            for (Object item : (Iterable<?>) object) array.put(value(item));
            return array;
        }
        return String.valueOf(object);
    }

    private static boolean contains(int[] values, int target) {
        if (values == null) return false;
        for (int item : values) if (item == target) return true;
        return false;
    }

    private static JSONObject labelled(Integer code, String kind) throws Exception {
        if (code == null) return new JSONObject().put("code", JSONObject.NULL).put("name", "UNREPORTED");
        String name = "UNKNOWN_" + code;
        if ("facing".equals(kind)) {
            if (code == CameraCharacteristics.LENS_FACING_FRONT) name = "FRONT";
            else if (code == CameraCharacteristics.LENS_FACING_BACK) name = "BACK";
            else if (code == CameraCharacteristics.LENS_FACING_EXTERNAL) name = "EXTERNAL";
        } else if ("level".equals(kind)) {
            if (code == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY) name = "LEGACY";
            else if (code == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED) name = "LIMITED";
            else if (code == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_FULL) name = "FULL";
            else if (code == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_3) name = "LEVEL_3";
            else if (code == CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_EXTERNAL) name = "EXTERNAL";
        } else if ("cfa".equals(kind)) {
            String[] cfa = {"RGGB", "GRBG", "GBRG", "BGGR", "RGB", "MONO", "NIR"};
            if (code >= 0 && code < cfa.length) name = cfa[code];
        }
        return new JSONObject().put("code", code).put("name", name);
    }

    private static JSONArray capabilities(int[] codes) throws Exception {
        if (codes == null) return new JSONArray();
        String[] names = {"BACKWARD_COMPATIBLE", "MANUAL_SENSOR", "MANUAL_POST_PROCESSING", "RAW",
                "PRIVATE_REPROCESSING", "READ_SENSOR_SETTINGS", "BURST_CAPTURE", "YUV_REPROCESSING",
                "DEPTH_OUTPUT", "CONSTRAINED_HIGH_SPEED_VIDEO", "MOTION_TRACKING", "LOGICAL_MULTI_CAMERA",
                "MONOCHROME", "SECURE_IMAGE_DATA", "SYSTEM_CAMERA", "OFFLINE_PROCESSING",
                "ULTRA_HIGH_RESOLUTION_SENSOR", "REMOSAIC_REPROCESSING", "DYNAMIC_RANGE_TEN_BIT",
                "STREAM_USE_CASE", "COLOR_SPACE_PROFILES"};
        JSONArray result = new JSONArray();
        for (int code : codes) {
            String name = code >= 0 && code < names.length ? names[code] : "UNKNOWN_" + code;
            result.put(new JSONObject().put("code", code).put("name", name));
        }
        return result;
    }

    private static List<String> sortedStrings(Set<String> values) {
        ArrayList<String> result = new ArrayList<>(values);
        Collections.sort(result);
        return result;
    }

    private static List<String> requestKeyNames(List<CaptureRequest.Key<?>> keys, boolean vendorOnly) {
        ArrayList<String> names = new ArrayList<>();
        if (keys != null) for (CaptureRequest.Key<?> key : keys) addKeyName(names, key.getName(), vendorOnly);
        Collections.sort(names);
        return names;
    }

    private static List<String> characteristicKeyNames(List<CameraCharacteristics.Key<?>> keys, boolean vendorOnly) {
        ArrayList<String> names = new ArrayList<>();
        if (keys != null) for (CameraCharacteristics.Key<?> key : keys) addKeyName(names, key.getName(), vendorOnly);
        Collections.sort(names);
        return names;
    }

    private static List<String> resultKeyNames(List<CaptureResult.Key<?>> keys, boolean vendorOnly) {
        ArrayList<String> names = new ArrayList<>();
        if (keys != null) for (CaptureResult.Key<?> key : keys) addKeyName(names, key.getName(), vendorOnly);
        Collections.sort(names);
        return names;
    }

    private static void addKeyName(List<String> names, String name, boolean vendorOnly) {
        if (name != null && (!vendorOnly || !name.startsWith("android."))) names.add(name);
    }

    private static String errorText(Throwable failure) {
        String message = failure.getMessage();
        return failure.getClass().getSimpleName() + (message == null ? "" : ": " + message);
    }
}
