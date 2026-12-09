package org.cas.cameraprobe;

import android.app.Instrumentation;
import android.app.UiAutomation;
import android.accessibilityservice.AccessibilityServiceInfo;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.system.Os;
import android.system.OsConstants;
import android.system.StructPollfd;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityWindowInfo;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.List;

/** Narrow UIAutomation bridge for explicitly requested UI inventory/actions. */
public final class ProbeAutomation extends Instrumentation {
    private static final int MAX_NODES = 400;
    private static final int MAX_DEPTH = 35;
    private static final int MAX_OUTPUT = 18000;
    private Bundle arguments;

    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        this.arguments = arguments == null ? new Bundle() : arguments;
        start();
    }

    private static final class Entry {
        final AccessibilityNodeInfo node;
        final int depth;
        Entry(AccessibilityNodeInfo node, int depth) { this.node = node; this.depth = depth; }
    }

    @Override public void onStart() {
        Bundle result = new Bundle();
        try {
            Bundle args = arguments;
            String command = args == null ? "" : args.getString("command", "");
            String value = args == null ? "" : args.getString("value", "");
            UiAutomation automation = getUiAutomation();
            AccessibilityServiceInfo info = automation.getServiceInfo();
            if (info != null) {
                info.flags |= AccessibilityServiceInfo.FLAG_REPORT_VIEW_IDS
                        | AccessibilityServiceInfo.FLAG_RETRIEVE_INTERACTIVE_WINDOWS;
                automation.setServiceInfo(info);
                waitBriefly();
            }
            String output;
            if ("list".equals(command)) {
                output = list(automation);
                result.putString("nodes", output);
                result.putBoolean("truncated", output.length() >= MAX_OUTPUT);
            } else if ("click_id".equals(command) || "click_text".equals(command) || "click_desc".equals(command)) {
                result.putString("result", click(automation, command, value));
            } else if ("shell_tap".equals(command)) {
                result.putString("result", shellTap(automation, value));
            } else if ("set_text".equals(command)) {
                String text = args == null ? null : args.getString("text");
                result.putString("result", setText(automation, value, text));
            } else {
                result.putString("result", "ERROR: unsupported command");
            }
        } catch (Throwable failure) {
            result.putString("result", "ERROR: " + failure.getClass().getSimpleName());
        }
        sendStatus(0, result);
        finish(0, new Bundle());
    }

    private String list(UiAutomation automation) {
        List<AccessibilityNodeInfo> roots = roots(automation);
        StringBuilder out = new StringBuilder("[");
        int seen = 0;
        outer: for (AccessibilityNodeInfo root : roots) {
            Deque<Entry> pending = new ArrayDeque<>();
            pending.add(new Entry(root, 0));
            while (!pending.isEmpty() && seen < MAX_NODES) {
                Entry entry = pending.removeFirst();
                AccessibilityNodeInfo node = entry.node;
                StringBuilder item = new StringBuilder();
                appendNode(item, node, false);
                if (out.length() + item.length() + 2 >= MAX_OUTPUT) break outer;
                if (seen++ > 0) out.append(',');
                out.append(item);
                if (entry.depth >= MAX_DEPTH) continue;
                for (int i = 0; i < node.getChildCount() && seen + pending.size() < MAX_NODES; i++) {
                    AccessibilityNodeInfo child = node.getChild(i);
                    if (child != null) pending.addLast(new Entry(child, entry.depth + 1));
                }
            }
            if (seen >= MAX_NODES || out.length() >= MAX_OUTPUT) break;
        }
        return out.append(']').toString();
    }

    private String click(UiAutomation automation, String command, String expected) {
        if (expected == null || expected.isEmpty()) return "ERROR: value is required";
        for (AccessibilityNodeInfo root : roots(automation)) {
            for (AccessibilityNodeInfo node : flatten(root)) {
                if (isPassword(node) || !matches(node, command, expected)) continue;
                AccessibilityNodeInfo candidate = node;
                for (int depth = 0; candidate != null && depth <= 10; depth++) {
                    if (isPassword(candidate)) break;
                    if (candidate.isClickable()) {
                        boolean ok = candidate.performAction(AccessibilityNodeInfo.ACTION_CLICK);
                        waitBriefly();
                        return actionResult(node, ok, false);
                    }
                    candidate = candidate.getParent();
                }
            }
        }
        return "NOT_FOUND: no exact matching clickable ancestor";
    }

    private String setText(UiAutomation automation, String expectedId, String value) {
        if (expectedId == null || expectedId.isEmpty()) return "ERROR: value must identify a view id";
        if (value == null) return "ERROR: text extra is required";
        for (AccessibilityNodeInfo root : roots(automation)) {
            for (AccessibilityNodeInfo node : flatten(root)) {
                if (isPassword(node)) continue;
                String id = id(node);
                if (!expectedId.equals(id) && !stripPackage(id).equals(expectedId)) continue;
                if (!node.isEditable()) continue;
                Bundle args = new Bundle();
                args.putCharSequence(AccessibilityNodeInfo.ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE, value);
                boolean ok = node.performAction(AccessibilityNodeInfo.ACTION_SET_TEXT, args);
                waitBriefly();
                // Deliberately do not return entered text or the resulting field text.
                return "SET_TEXT " + (ok ? "OK" : "FAILED") + " id=" + limit(id, 240) + " bounds=" + bounds(node);
            }
        }
        return "NOT_FOUND: no exact matching non-password editable view id";
    }

    private String shellTap(UiAutomation automation, String value) {
        if (value == null || value.trim().isEmpty()) return "ERROR: coordinates are required";
        String[] xy = value.trim().split("\\s+");
        if (xy.length != 2) return "ERROR: coordinates must be x y";
        if (android.os.Build.VERSION.SDK_INT < 31) {
            return "SHELL_TAP FAILED: verified shell taps require Android 12/API 31";
        }
        ParcelFileDescriptor[] pipes = null;
        try {
            int x = Integer.parseInt(xy[0]);
            int y = Integer.parseInt(xy[1]);
            // Run a shell through its stdin: executeShellCommand does not parse shell quoting.
            // Merge stderr before running input so permission failures are part of the result.
            pipes = automation.executeShellCommandRw("sh");
            if (pipes == null || pipes.length < 2 || pipes[0] == null || pipes[1] == null) {
                return "SHELL_TAP FAILED: shell pipes are unavailable";
            }
            final String marker = "__CAS_TAP_EXIT__=";
            String script = "input tap " + x + " " + y + " 2>&1\n"
                    + "cas_tap_status=$?\n"
                    + "printf '\\n" + marker + "%s\\n' \"$cas_tap_status\"\n"
                    + "exit \"$cas_tap_status\"\n";
            try (OutputStream input = new ParcelFileDescriptor.AutoCloseOutputStream(pipes[1])) {
                input.write(script.getBytes(StandardCharsets.UTF_8));
            }

            ByteArrayOutputStream captured = new ByteArrayOutputStream();
            byte[] buffer = new byte[1024];
            StructPollfd poll = new StructPollfd();
            poll.fd = pipes[0].getFileDescriptor();
            poll.events = (short) (OsConstants.POLLIN | OsConstants.POLLHUP | OsConstants.POLLERR);
            long deadline = SystemClock.elapsedRealtime() + 8000L;
            boolean complete = false;
            boolean truncated = false;
            while (SystemClock.elapsedRealtime() < deadline) {
                int remaining = (int) Math.min(250L, deadline - SystemClock.elapsedRealtime());
                if (remaining <= 0) break;
                if (Os.poll(new StructPollfd[] { poll }, remaining) == 0) continue;
                if ((poll.revents & OsConstants.POLLNVAL) != 0) {
                    throw new IOException("shell output pipe became invalid");
                }
                int count = Os.read(poll.fd, buffer, 0, buffer.length);
                if (count == 0) {
                    complete = true;
                    break;
                }
                int keep = Math.min(count, Math.max(0, 8192 - captured.size()));
                captured.write(buffer, 0, keep);
                if (keep < count) truncated = true;
            }
            String output = new String(captured.toByteArray(), StandardCharsets.UTF_8);
            int markerAt = output.lastIndexOf("\n" + marker);
            String details = markerAt >= 0 ? output.substring(0, markerAt).trim() : output.trim();
            String diagnostics = " output=" + quote(limit(details, 4096))
                    + ((truncated || details.length() > 4096) ? " outputTruncated=true" : "");
            if (!complete) return "SHELL_TAP FAILED timeout=8000ms" + diagnostics;
            if (markerAt < 0) return "SHELL_TAP FAILED: missing command exit status" + diagnostics;
            int status = Integer.parseInt(output.substring(markerAt + marker.length() + 1).trim());
            String lower = details.toLowerCase(java.util.Locale.ROOT);
            boolean denied = lower.contains("inject_events") || lower.contains("securityexception")
                    || lower.contains("permission denied") || lower.contains("permission denial");
            if (status != 0 || denied) {
                return "SHELL_TAP FAILED exit=" + status + " x=" + x + " y=" + y + diagnostics;
            }
            waitBriefly();
            // This confirms command execution; callers must still verify the resulting UI.
            return "SHELL_TAP OK exit=0 x=" + x + " y=" + y + diagnostics;
        } catch (Throwable failure) {
            return "SHELL_TAP FAILED " + failure.getClass().getSimpleName()
                    + " message=" + quote(limit(String.valueOf(failure.getMessage()), 500));
        } finally {
            if (pipes != null) for (ParcelFileDescriptor pipe : pipes) {
                if (pipe == null) continue;
                try { pipe.close(); } catch (IOException ignored) { }
            }
        }
    }

    private static List<AccessibilityNodeInfo> roots(UiAutomation automation) {
        ArrayList<AccessibilityNodeInfo> result = new ArrayList<>();
        try {
            List<AccessibilityWindowInfo> windows = automation.getWindows();
            if (windows != null) for (AccessibilityWindowInfo window : windows) {
                if (window == null) continue;
                AccessibilityNodeInfo root = window.getRoot();
                if (root != null) result.add(root);
            }
        } catch (RuntimeException ignored) { }
        if (result.isEmpty()) {
            AccessibilityNodeInfo root = automation.getRootInActiveWindow();
            if (root != null) result.add(root);
        }
        return result;
    }

    private static List<AccessibilityNodeInfo> flatten(AccessibilityNodeInfo root) {
        ArrayList<AccessibilityNodeInfo> result = new ArrayList<>();
        Deque<Entry> pending = new ArrayDeque<>();
        pending.add(new Entry(root, 0));
        while (!pending.isEmpty() && result.size() < MAX_NODES) {
            Entry entry = pending.removeFirst();
            result.add(entry.node);
            if (entry.depth >= MAX_DEPTH) continue;
            for (int i = 0; i < entry.node.getChildCount() && result.size() + pending.size() < MAX_NODES; i++) {
                AccessibilityNodeInfo child = entry.node.getChild(i);
                if (child != null) pending.addLast(new Entry(child, entry.depth + 1));
            }
        }
        return result;
    }

    private static boolean matches(AccessibilityNodeInfo node, String command, String expected) {
        if ("click_id".equals(command)) {
            String id = id(node);
            return expected.equals(id) || expected.equals(stripPackage(id));
        }
        CharSequence text = "click_desc".equals(command) ? node.getContentDescription() : node.getText();
        return text != null && expected.contentEquals(text);
    }

    private static boolean isPassword(AccessibilityNodeInfo node) {
        return node.isPassword();
    }

    private static String actionResult(AccessibilityNodeInfo matched, boolean ok, boolean omitText) {
        StringBuilder out = new StringBuilder(ok ? "CLICK OK" : "CLICK FAILED");
        out.append(" id=").append(limit(id(matched), 240)).append(" bounds=").append(bounds(matched));
        if (!omitText && !isPassword(matched)) {
            CharSequence text = matched.getText();
            if (text != null) out.append(" text=").append(quote(limit(text.toString(), 180)));
        }
        return out.toString();
    }

    private static void appendNode(StringBuilder out, AccessibilityNodeInfo node, boolean omitText) {
        out.append("{\"id\":").append(quote(limit(id(node), 240)))
           .append(",\"bounds\":").append(quote(bounds(node)))
           .append(",\"clickable\":").append(node.isClickable())
           .append(",\"editable\":").append(node.isEditable());
        if (isPassword(node)) {
            out.append(",\"password\":true");
        } else if (!omitText) {
            CharSequence text = node.getText();
            if (text != null) out.append(",\"text\":").append(quote(limit(text.toString(), 180)));
            CharSequence description = node.getContentDescription();
            if (description != null) out.append(",\"description\":").append(quote(limit(description.toString(), 180)));
        }
        out.append('}');
    }

    private static String id(AccessibilityNodeInfo node) {
        String id = node.getViewIdResourceName();
        return id == null ? "" : id;
    }

    private static String stripPackage(String id) {
        int colon = id.indexOf(':');
        return colon < 0 ? id : id.substring(colon + 1);
    }

    private static String bounds(AccessibilityNodeInfo node) {
        android.graphics.Rect rect = new android.graphics.Rect();
        node.getBoundsInScreen(rect);
        return rect.flattenToString();
    }

    private static String quote(String value) {
        return org.json.JSONObject.quote(value);
    }

    private static String limit(String value, int length) {
        return value.length() <= length ? value : value.substring(0, length);
    }

    private static void waitBriefly() {
        try { Thread.sleep(200L); }
        catch (InterruptedException e) { Thread.currentThread().interrupt(); }
    }
}
