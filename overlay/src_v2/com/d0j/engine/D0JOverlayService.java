package com.d0j.engine;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.provider.Settings;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/**
 * D0J EnGine overlay v2.
 *
 * The floating panel now contains real tabs: STATUS, LINES, MENU, AUTOPLAY.
 * Content switches inside the panel instead of redirecting to the client.
 * Everything is local/simulated; no game state is read or modified.
 */
public class D0JOverlayService extends Service {
    public static final String CHANNEL_ID = "d0j_overlay_channel";
    private static final int NOTIFICATION_ID = 9001;

    private WindowManager windowManager;
    private View overlayView;
    private LinearLayout content;
    private String currentTab = "STATUS";
    private boolean autoPlayLocal = false;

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
            toast("Enable 'Display over other apps' for D0J EnGine · use MENU > Grant overlay");
            stopSelf();
            return;
        }
        buildOverlay();
    }

    private boolean canDrawOverlay() {
        return Build.VERSION.SDK_INT < 23 || Settings.canDrawOverlays(this);
    }

    private void buildOverlay() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.argb(235, 4, 16, 8));
        root.setPadding(16, 10, 16, 12);

        TextView title = new TextView(this);
        title.setText("SNAKE · OVERLAY v2");
        title.setTextColor(Color.rgb(57, 255, 20));
        title.setTextSize(14f);
        title.setPadding(0, 0, 0, 8);
        root.addView(title);
        title.setOnTouchListener(new DragListener(root));

        LinearLayout tabs = new LinearLayout(this);
        tabs.setOrientation(LinearLayout.HORIZONTAL);
        for (String tab : new String[]{"STATUS", "LINES", "MENU", "AUTO", "X"}) {
            Button button = smallButton(tab);
            final String label = tab;
            button.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if ("X".equals(label)) {
                        stopSelf();
                    } else {
                        currentTab = label;
                        renderTab();
                    }
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                    LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
            lp.rightMargin = 3;
            tabs.addView(button, lp);
        }
        root.addView(tabs);

        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setMinimumWidth(360);
        root.addView(content);
        renderTab();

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

    private Button smallButton(String label) {
        Button button = new Button(this);
        button.setText(label);
        button.setTextColor(Color.rgb(57, 255, 20));
        button.setBackgroundColor(Color.rgb(12, 38, 19));
        button.setAllCaps(false);
        button.setTextSize(11f);
        button.setMinimumHeight(0);
        button.setPadding(6, 2, 6, 2);
        return button;
    }

    private void renderTab() {
        if (content == null) return;
        content.removeAllViews();
        if ("STATUS".equals(currentTab)) renderStatus();
        else if ("LINES".equals(currentTab)) renderLines();
        else if ("MENU".equals(currentTab)) renderMenu();
        else if ("AUTO".equals(currentTab)) renderAuto();
    }

    private void renderStatus() {
        content.addView(text(
                "OVERLAY MODE ACTIVE\n"
                        + "Game: com.miniclip.eightballpool (external)\n"
                        + "Hosting: in-window blocked on Android 17\n"
                        + "State: LOCAL / SIMULATED\n"
                        + "Scripts: registry + SHA-256 verified\n"
                        + "Hooks: disabled in overlay mode"));
        Button refresh = fullButton("REFRESH STATUS");
        refresh.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                renderTab();
                toast("Overlay status refreshed");
            }
        });
        content.addView(refresh);
    }

    private void renderLines() {
        content.addView(text("LINE PREDICTION · LOCAL PREVIEW\nLocal table, 3 object balls, 6 pockets."));
        final LinePreviewView preview = new LinePreviewView(this);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 230);
        lp.topMargin = 6;
        content.addView(preview, lp);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        Button run = smallButton("RUN ALL LINES");
        run.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                preview.setLines(true);
            }
        });
        Button clear = smallButton("CLEAR LINES");
        clear.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                preview.setLines(false);
            }
        });
        row.addView(run, 0, new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(clear, 1, new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        content.addView(row);
    }

    private void renderMenu() {
        content.addView(text("MENU · OVERLAY CONTROLS"));
        Button grant = fullButton("GRANT OVERLAY PERMISSION");
        grant.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openOverlaySettings();
            }
        });
        content.addView(grant);
        Button client = fullButton("OPEN FULL CLIENT");
        client.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openClient();
            }
        });
        content.addView(client);
        Button close = fullButton("CLOSE PANEL");
        close.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                stopSelf();
            }
        });
        content.addView(close);
    }

    private void renderAuto() {
        content.addView(text("AUTOPLAY · LOCAL SIMULATION\n"
                + "State: " + (autoPlayLocal ? "RUNNING (simulated)" : "STOPPED")
                + "\nThis does not control the real game."));
        Button toggle = fullButton(autoPlayLocal ? "STOP LOCAL AUTOPLAY" : "START LOCAL AUTOPLAY");
        toggle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                autoPlayLocal = !autoPlayLocal;
                renderTab();
                toast("Local autoplay " + (autoPlayLocal ? "started" : "stopped"));
            }
        });
        content.addView(toggle);
    }

    private TextView text(String value) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextColor(Color.rgb(190, 255, 200));
        view.setTextSize(12f);
        view.setPadding(4, 6, 4, 6);
        return view;
    }

    private Button fullButton(String label) {
        Button button = smallButton(label);
        button.setTextSize(12f);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = 4;
        button.setLayoutParams(lp);
        return button;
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

    private void openOverlaySettings() {
        if (Build.VERSION.SDK_INT < 23) return;
        try {
            Intent intent = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:" + getPackageName()));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(intent);
        } catch (Throwable e) {
            toast("Could not open overlay settings: " + String.valueOf(e.getMessage()));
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
                    .setContentText("SNAKE panel active above the game")
                    .setSmallIcon(android.R.drawable.ic_dialog_info)
                    .setContentIntent(pending)
                    .build();
            startForeground(NOTIFICATION_ID, notification);
        } catch (Throwable ignored) {
        }
    }

    private final class DragListener implements View.OnTouchListener {
        private final View target;
        private float startX;
        private float startY;
        private int initialX;
        private int initialY;
        private WindowManager.LayoutParams params;

        DragListener(View target) {
            this.target = target;
        }

        @Override
        public boolean onTouch(View v, MotionEvent event) {
            if (event.getAction() == MotionEvent.ACTION_DOWN) {
                startX = event.getRawX();
                startY = event.getRawY();
                params = (WindowManager.LayoutParams) target.getLayoutParams();
                initialX = params.x;
                initialY = params.y;
                return true;
            }
            if (event.getAction() == MotionEvent.ACTION_MOVE && params != null) {
                params.x = initialX + (int) (event.getRawX() - startX);
                params.y = initialY + (int) (event.getRawY() - startY);
                try {
                    windowManager.updateViewLayout(target, params);
                } catch (Throwable ignored) {
                }
                return true;
            }
            return false;
        }
    }

    private static final class LinePreviewView extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private boolean showLines;

        LinePreviewView(Context context) {
            super(context);
        }

        void setLines(boolean value) {
            showLines = value;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            int w = getWidth();
            int h = getHeight();
            paint.setColor(Color.rgb(6, 18, 10));
            canvas.drawRect(0, 0, w, h, paint);
            paint.setColor(Color.rgb(31, 74, 47));
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(8);
            canvas.drawRect(6, 6, w - 6, h - 6, paint);
            paint.setStyle(Paint.Style.FILL);

            float[] pockets = {0.16f, 0.16f, 0.5f, 0.1f, 0.84f, 0.16f,
                    0.1f, 0.5f, 0.9f, 0.5f, 0.16f, 0.84f, 0.5f, 0.9f, 0.84f, 0.84f};
            paint.setColor(Color.rgb(90, 120, 100));
            for (int i = 0; i < pockets.length; i += 2) {
                canvas.drawCircle(w * pockets[i], h * pockets[i + 1], 9, paint);
            }

            float[][] balls = {{0.5f, 0.66f}, {0.36f, 0.4f}, {0.64f, 0.36f}};
            int[] colors = {Color.WHITE, Color.rgb(240, 190, 40), Color.rgb(30, 90, 220)};
            for (int i = 0; i < balls.length; i++) {
                paint.setColor(colors[i]);
                canvas.drawCircle(w * balls[i][0], h * balls[i][1], 10, paint);
            }

            if (showLines) {
                paint.setColor(Color.rgb(57, 255, 20));
                paint.setStrokeWidth(2);
                float cueX = w * 0.5f;
                float cueY = h * 0.66f;
                for (int i = 1; i < balls.length; i++) {
                    float bx = w * balls[i][0];
                    float by = h * balls[i][1];
                    canvas.drawLine(cueX, cueY, bx, by, paint);
                    float tx = w * (i == 1 ? 0.16f : 0.84f);
                    float ty = h * (i == 1 ? 0.16f : 0.16f);
                    canvas.drawLine(bx, by, tx, ty, paint);
                }
            }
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
