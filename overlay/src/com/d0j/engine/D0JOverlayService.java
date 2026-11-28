package com.d0j.engine;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.os.Build;
import android.os.IBinder;
import android.provider.Settings;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

/**
 * System overlay fallback for D0J EnGine.
 *
 * In-window hosting is unavailable on Android 17 because hidden-API hooks
 * cannot replace the ActivityManager/PackageManager proxies. This service
 * draws the SNAKE rail above the externally launched game instead of
 * attaching to the game's decor view. It never reads or modifies game state.
 */
public class D0JOverlayService extends Service {
    public static final String CHANNEL_ID = "d0j_overlay_channel";
    private static final int NOTIFICATION_ID = 9001;

    private WindowManager windowManager;
    private View overlayView;

    @Override
    public void onCreate() {
        super.onCreate();
        startForegroundSafe();
        windowManager = (WindowManager) getSystemService(Context.WINDOW_SERVICE);
        if (windowManager == null) {
            stopSelf();
            return;
        }
        if (!canDrawOverlay()) {
            toast("Enable 'Display over other apps' for D0J EnGine, then press START SESSION again");
            stopSelf();
            return;
        }
        buildOverlay();
    }

    private boolean canDrawOverlay() {
        return Build.VERSION.SDK_INT < 23 || Settings.canDrawOverlays(this);
    }

    private void buildOverlay() {
        final LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.argb(225, 5, 18, 9));
        root.setPadding(20, 14, 20, 16);

        final TextView title = new TextView(this);
        title.setText("SNAKE · OVERLAY");
        title.setTextColor(Color.rgb(57, 255, 20));
        title.setTextSize(15f);
        title.setPadding(0, 0, 0, 10);
        root.addView(title);

        addButton(root, "STATUS", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toast("OVERLAY MODE ACTIVE · external game · local simulated state");
            }
        });
        addButton(root, "LINES", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toast("LINE PREDICTION: local simulation only");
                openClient();
            }
        });
        addButton(root, "AUTOPLAY", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                toast("AUTOPLAY: local simulation only");
                openClient();
            }
        });
        addButton(root, "MENU", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openClient();
            }
        });
        addButton(root, "X CLOSE", new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                stopSelf();
            }
        });

        title.setOnTouchListener(new View.OnTouchListener() {
            private float startX;
            private float startY;
            private int initialX;
            private int initialY;
            private WindowManager.LayoutParams params;

            @Override
            public boolean onTouch(View v, MotionEvent event) {
                switch (event.getAction()) {
                    case MotionEvent.ACTION_DOWN:
                        startX = event.getRawX();
                        startY = event.getRawY();
                        params = (WindowManager.LayoutParams) root.getLayoutParams();
                        initialX = params.x;
                        initialY = params.y;
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        params.x = initialX + (int) (event.getRawX() - startX);
                        params.y = initialY + (int) (event.getRawY() - startY);
                        try {
                            windowManager.updateViewLayout(root, params);
                        } catch (Exception ignored) {
                        }
                        return true;
                    default:
                        return false;
                }
            }
        });

        int type = Build.VERSION.SDK_INT >= 26
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        WindowManager.LayoutParams params = new WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                type,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                PixelFormat.TRANSLUCENT);
        params.gravity = Gravity.TOP | Gravity.START;
        params.x = 16;
        params.y = 140;

        try {
            windowManager.addView(root, params);
            overlayView = root;
        } catch (Throwable e) {
            toast("Overlay failed: " + String.valueOf(e.getMessage()));
            stopSelf();
        }
    }

    private void addButton(LinearLayout parent, String label, View.OnClickListener listener) {
        Button button = new Button(this);
        button.setText(label);
        button.setTextColor(Color.rgb(57, 255, 20));
        button.setBackgroundColor(Color.rgb(12, 38, 19));
        button.setAllCaps(false);
        button.setOnClickListener(listener);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = 4;
        parent.addView(button, lp);
    }

    private void openClient() {
        Intent intent = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (intent != null) {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
            try {
                startActivity(intent);
            } catch (Throwable ignored) {
            }
        }
    }

    private void toast(String message) {
        try {
            Toast.makeText(this, message, Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {
        }
    }

    private void startForegroundSafe() {
        if (Build.VERSION.SDK_INT < 26) return;
        try {
            NotificationManager manager = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
            if (manager != null) {
                NotificationChannel channel = new NotificationChannel(
                        CHANNEL_ID, "D0J Overlay", NotificationManager.IMPORTANCE_LOW);
                manager.createNotificationChannel(channel);
            }
            Intent open = getPackageManager().getLaunchIntentForPackage(getPackageName());
            PendingIntent pending = PendingIntent.getActivity(this, 0, open,
                    PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
            Notification notification = new Notification.Builder(this, CHANNEL_ID)
                    .setContentTitle("D0J EnGine overlay")
                    .setContentText("SNAKE menu active above the game")
                    .setSmallIcon(android.R.drawable.ic_dialog_info)
                    .setContentIntent(pending)
                    .build();
            startForeground(NOTIFICATION_ID, notification);
        } catch (Throwable ignored) {
        }
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        return START_STICKY;
    }

    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public void onDestroy() {
        if (overlayView != null && windowManager != null) {
            try {
                windowManager.removeView(overlayView);
            } catch (Throwable ignored) {
            }
        }
        overlayView = null;
        super.onDestroy();
    }
}
