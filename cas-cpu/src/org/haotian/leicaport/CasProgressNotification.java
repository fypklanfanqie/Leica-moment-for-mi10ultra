package org.haotian.leicaport;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Build;
import android.util.Log;

/** Best-effort status notification for the portable photo pipeline. */
public final class CasProgressNotification {
    private static final String TAG = "CasProgress";
    private static final String CHANNEL = "leica_processing";
    private static final int ID = 0xCA51;
    private static volatile boolean active;
    private static volatile Context context;
    private static volatile int lastPercent = -1;
    private static int pending;

    private CasProgressNotification() {}

    public static synchronized void start(Context value) {
        if (pending > 0) {
            pending++;
            return;
        }
        pending++;
        try {
            context = value == null ? null : value.getApplicationContext();
            active = canNotify(context);
            lastPercent = -1;
            if (active) update(2, "Preparing photo");
        } catch (Throwable failure) {
            active = false;
            Log.w(TAG, "Notification unavailable", failure);
        }
    }

    public static synchronized void update(int percent, String text) {
        Context value = context;
        if (!active || value == null) return;
        try {
            int bounded = Math.max(0, Math.min(100, percent));
            if (bounded < lastPercent) bounded = lastPercent;
            lastPercent = bounded;
            NotificationManager manager = (NotificationManager)
                    value.getSystemService(Context.NOTIFICATION_SERVICE);
            if (manager == null) return;
            if (Build.VERSION.SDK_INT >= 26) {
                NotificationChannel channel = new NotificationChannel(CHANNEL,
                        "Leica processing", NotificationManager.IMPORTANCE_LOW);
                channel.setDescription("Photo processing progress");
                manager.createNotificationChannel(channel);
            }
            Notification.Builder builder = Build.VERSION.SDK_INT >= 26
                    ? new Notification.Builder(value, CHANNEL)
                    : new Notification.Builder(value);
            Notification notification = builder.setSmallIcon(android.R.drawable.ic_menu_camera)
                    .setContentTitle("Leica photo")
                    .setContentText(text == null ? "Processing" : text)
                    .setProgress(100, bounded, false)
                    .setOngoing(true)
                    .setOnlyAlertOnce(true)
                    .build();
            manager.notify(ID, notification);
        } catch (Throwable failure) {
            active = false;
            Log.w(TAG, "Notification unavailable", failure);
        }
    }

    public static synchronized void finish() {
        if (pending > 0) pending--;
        if (pending > 0) return;
        Context value = context;
        if (value == null) {
            active = false;
            context = null;
            lastPercent = -1;
            return;
        }
        try {
            NotificationManager manager = (NotificationManager)
                    value.getSystemService(Context.NOTIFICATION_SERVICE);
            if (manager != null) manager.cancel(ID);
        } catch (Throwable failure) {
            Log.w(TAG, "Notification cleanup failed", failure);
        } finally {
            active = false;
            context = null;
            lastPercent = -1;
        }
    }

    private static boolean canNotify(Context value) {
        if (value == null) return false;
        try {
            if (Build.VERSION.SDK_INT >= 33
                    && value.checkSelfPermission("android.permission.POST_NOTIFICATIONS")
                    != PackageManager.PERMISSION_GRANTED) return false;
            return value.getSystemService(Context.NOTIFICATION_SERVICE) != null;
        } catch (Throwable failure) {
            return false;
        }
    }
}
