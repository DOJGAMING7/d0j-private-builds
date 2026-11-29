package com.d0j.engine;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.provider.Settings;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import android.widget.Toast;

/**
 * D0J EnGine - Overlay v3 (frontend / control layer).
 *
 * Mirrors the client's real ModMenu (6 tabs) as a floating panel over the
 * externally launched game. Every control writes the SAME config_* keys used
 * by the client and by Phase 2 scripts. The scripts themselves are not part
 * of this build; this is the control panel they will hook into.
 */
public class D0JOverlayService extends Service {
    private static final String CHANNEL_ID = "d0j_overlay_channel";
    private static final int NOTIFICATION_ID = 9001;
    private static final String PREF_NAME = "d0j_native";
    private static final String CHIP_KEY = "d0j_overlay_chips";
    private static final String GAME = "com.miniclip.eightballpool";
    private static final String LOGO = "public/assets/snake-mark-1Smh28Nh.png";
    private static final String GREEN = "#39FF14";

    private WindowManager wm;
    private SharedPreferences prefs;
    private View iconView;
    private View panelView;
    private View chipView;
    private LinearLayout chipRow;
    private LinearLayout content;
    private String tab = "status";
    private String testResult = "Quick test not run";
    private String foundationReport = "";
    private boolean showPreview;
    private String shellResult = "Shell test not run";
    private String screenInfo = "No capture yet";
    private Bitmap screenBitmap;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());

    // ---------------------------------------------------------------- prefs
    private String cfg(String key, String def) {
        return prefs.getString("config_" + key, def);
    }

    private boolean cfgBool(String key, boolean def) {
        String v = cfg(key, null);
        return v == null ? def : Boolean.parseBoolean(v);
    }

    private int cfgInt(String key, int def) {
        String v = cfg(key, null);
        if (v == null) return def;
        try {
            return (int) Double.parseDouble(v);
        } catch (Throwable ignored) {
            return def;
        }
    }

    private String cfgStr(String key, String def) {
        String v = cfg(key, null);
        return v == null ? def : v;
    }

    private void setCfgBool(String key, boolean value) {
        prefs.edit().putString("config_" + key, String.valueOf(value)).apply();
    }

    private void setCfgInt(String key, int value) {
        prefs.edit().putString("config_" + key, String.valueOf(value)).apply();
    }

    private void setCfgStr(String key, String value) {
        prefs.edit().putString("config_" + key, value).apply();
    }

    private java.util.Set<String> chipKeys() {
        java.util.Set<String> out = new java.util.LinkedHashSet<>();
        String raw = prefs.getString(CHIP_KEY, "");
        if (raw == null || raw.length() == 0) return out;
        for (String p : raw.split(",")) {
            if (p.length() > 0) out.add(p);
        }
        // POCKET is part of the foundation UI. It stays visible until the
        // user explicitly long-presses it to hide it.
        if (!prefs.getBoolean("chip_hidden_showPockets", false)) out.add("showPockets");
        return out;
    }

    private void setChipKey(String key, boolean on) {
        java.util.Set<String> set = chipKeys();
        if (on) set.add(key); else set.remove(key);
        StringBuilder b = new StringBuilder();
        for (String k : set) {
            if (b.length() > 0) b.append(',');
            b.append(k);
        }
        prefs.edit().putString(CHIP_KEY, b.toString()).apply();
        renderChips();
    }

    private int dp(float value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    // -------------------------------------------------------------- service
    @Override
    public void onCreate() {
        super.onCreate();
        prefs = getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE);
        D0JShizuku.init(this);
        D0JFoundation.markAlive();
        startForegroundSafe();
        wm = (WindowManager) getSystemService(Context.WINDOW_SERVICE);
        if (wm == null) {
            stopSelf();
            return;
        }
        if (!canDraw()) {
            toast("Enable 'Display over other apps' then press START SESSION again");
            stopSelf();
            return;
        }
        buildIcon();
    }

    private boolean canDraw() {
        return Build.VERSION.SDK_INT < 23 || Settings.canDrawOverlays(this);
    }

    private int overlayType() {
        return Build.VERSION.SDK_INT >= 26
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
    }

    private WindowManager.LayoutParams baseParams(int w, int h, int x, int y) {
        WindowManager.LayoutParams p = new WindowManager.LayoutParams(
                w, h, overlayType(),
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                PixelFormat.TRANSLUCENT);
        p.gravity = Gravity.TOP | Gravity.START;
        p.x = x;
        p.y = y;
        return p;
    }

    // ----------------------------------------------------------- logo / icon
    private void buildIcon() {
        FrameLayout root = new FrameLayout(this);
        GradientDrawable ring = new GradientDrawable();
        ring.setShape(GradientDrawable.OVAL);
        ring.setColor(Color.rgb(4, 20, 10));
        ring.setStroke(dp(2), Color.rgb(57, 255, 20));
        root.setBackground(ring);

        ImageView logo = new ImageView(this);
        logo.setAdjustViewBounds(true);
        logo.setScaleType(ImageView.ScaleType.FIT_CENTER);
        try {
            Bitmap bitmap = BitmapFactory.decodeStream(getAssets().open(LOGO));
            if (bitmap != null) logo.setImageBitmap(bitmap);
        } catch (Throwable ignored) {
            logo.setImageResource(android.R.drawable.ic_menu_manage);
        }
        root.addView(logo, new FrameLayout.LayoutParams(dp(50), dp(50), Gravity.CENTER));

        int x = prefs.getInt("float_x", 16);
        int y = prefs.getInt("float_y", 140);
        root.setOnTouchListener(new IconDrag(root));
        try {
            wm.addView(root, baseParams(dp(66), dp(66), x, y));
            iconView = root;
            renderChips();
        } catch (Throwable e) {
            toast("Overlay icon failed: " + String.valueOf(e.getMessage()));
            stopSelf();
        }
    }

    private final class IconDrag implements View.OnTouchListener {
        private final View target;
        private float startX, startY;
        private int initX, initY;
        private boolean moved;

        IconDrag(View target) {
            this.target = target;
        }

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            if (e.getAction() == MotionEvent.ACTION_DOWN) {
                startX = e.getRawX();
                startY = e.getRawY();
                WindowManager.LayoutParams p = (WindowManager.LayoutParams) target.getLayoutParams();
                initX = p.x;
                initY = p.y;
                moved = false;
                return true;
            }
            if (e.getAction() == MotionEvent.ACTION_MOVE) {
                int nx = initX + (int) (e.getRawX() - startX);
                int ny = initY + (int) (e.getRawY() - startY);
                if (Math.abs(nx - initX) > 6 || Math.abs(ny - initY) > 6) moved = true;
                try {
                    WindowManager.LayoutParams p = (WindowManager.LayoutParams) target.getLayoutParams();
                    p.x = nx;
                    p.y = ny;
                    wm.updateViewLayout(target, p);
                    moveChips(nx, ny + dp(70));
                } catch (Throwable ignored) {
                }
                return true;
            }
            if (e.getAction() == MotionEvent.ACTION_UP) {
                if (!moved) openPanel();
                else {
                    WindowManager.LayoutParams p = (WindowManager.LayoutParams) target.getLayoutParams();
                    prefs.edit().putInt("float_x", p.x).putInt("float_y", p.y).apply();
                }
                return true;
            }
            return false;
        }
    }

    private void moveChips(int x, int y) {
        if (chipView == null) return;
        try {
            WindowManager.LayoutParams p = (WindowManager.LayoutParams) chipView.getLayoutParams();
            p.x = x;
            p.y = y;
            wm.updateViewLayout(chipView, p);
        } catch (Throwable ignored) {
        }
    }

    // ----------------------------------------------------------- quick chips
    private void renderChips() {
        if (iconView == null) return;
        java.util.Set<String> keys = chipKeys();
        if (chipView != null) {
            try {
                wm.removeView(chipView);
            } catch (Throwable ignored) {
            }
            chipView = null;
            chipRow = null;
        }
        if (keys.isEmpty()) return;

        chipRow = new LinearLayout(this);
        chipRow.setOrientation(LinearLayout.HORIZONTAL);
        chipRow.setBackgroundColor(Color.argb(210, 4, 16, 8));
        for (String key : keys) {
            chipRow.addView(chipButton(key));
        }
        WindowManager.LayoutParams icon = (WindowManager.LayoutParams) iconView.getLayoutParams();
        try {
            wm.addView(chipRow, baseParams(WindowManager.LayoutParams.WRAP_CONTENT,
                    WindowManager.LayoutParams.WRAP_CONTENT, icon.x, icon.y + dp(70)));
            chipView = chipRow;
        } catch (Throwable ignored) {
        }
    }

    private Button chipButton(final String key) {
        boolean on = chipValue(key);
        String label = chipLabel(key) + (on ? " ON" : " OFF");
        Button b = new Button(this);
        b.setText(label);
        b.setTextSize(10f);
        b.setAllCaps(false);
        b.setMinimumHeight(0);
        b.setPadding(dp(6), dp(2), dp(6), dp(2));
        b.setTextColor(on ? Color.rgb(57, 255, 20) : Color.rgb(200, 210, 200));
        b.setBackgroundColor(on ? Color.rgb(10, 52, 22) : Color.rgb(26, 30, 26));
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean next = !chipValue(key);
                applyChipValue(key, next);
                renderChips();
                if (panelView != null) renderTab();
                toast(chipLabel(key) + " " + (next ? "ON" : "OFF"));
            }
        });
        b.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                if ("showPockets".equals(key)) {
                    prefs.edit().putBoolean("chip_hidden_showPockets", true).apply();
                }
                setChipKey(key, false);
                toast(chipLabel(key) + " chip hidden");
                return true;
            }
        });
        return b;
    }

    private boolean chipValue(String key) {
        if ("showLines".equals(key)) return cfgBool("showLines", true);
        if ("showPockets".equals(key)) return cfgBool("showPockets", true);
        return cfgBool(key, false);
    }

    private void applyChipValue(String key, boolean value) {
        setCfgBool(key, value);
    }

    private String chipLabel(String key) {
        if ("autoPlay".equals(key)) return "AUTO";
        if ("autoQueue".equals(key)) return "QUEUE";
        if ("showLines".equals(key)) return "LINES";
        if ("showPockets".equals(key)) return "POCKET";
        return key.toUpperCase();
    }

    // --------------------------------------------------------------- panel
    private void openPanel() {
        if (panelView != null) return;
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.argb(240, 3, 14, 7));
        root.setPadding(dp(10), dp(8), dp(10), dp(10));

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(android.view.Gravity.CENTER_VERTICAL);
        header.setBackgroundColor(Color.rgb(7, 32, 15));
        header.setPadding(dp(8), dp(6), dp(8), dp(6));

        TextView brand = new TextView(this);
        brand.setText("SNAKE ENGINE");
        brand.setTextColor(Color.rgb(57, 255, 20));
        brand.setTextSize(14f);
        brand.setTypeface(null, android.graphics.Typeface.BOLD);
        brand.setLayoutParams(new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        header.addView(brand);

        Button close = tinyButton("X");
        close.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                closePanel();
            }
        });
        header.addView(close);
        header.setOnTouchListener(new PanelDrag(root));
        root.addView(header);

        TextView sub = new TextView(this);
        sub.setText("8 Ball Pool · " + GAME);
        sub.setTextColor(Color.rgb(150, 220, 160));
        sub.setTextSize(10f);
        sub.setPadding(dp(8), dp(4), 0, dp(4));
        root.addView(sub);

        LinearLayout tabs = new LinearLayout(this);
        tabs.setOrientation(LinearLayout.HORIZONTAL);
        String[] ids = {"status", "auto", "eightball", "lines", "queue", "settings"};
        String[] labels = {"STAT", "AUTO", "8BP", "LINES", "QUEUE", "SET"};
        for (int i = 0; i < ids.length; i++) {
            final String id = ids[i];
            Button t = tinyButton(labels[i]);
            t.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    tab = id;
                    renderTab();
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                    LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
            lp.rightMargin = dp(2);
            tabs.addView(t, lp);
        }
        root.addView(tabs);

        ScrollView scroll = new ScrollView(this);
        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(content, new ScrollView.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                dp(340), dp(500));
        slp.topMargin = dp(6);
        root.addView(scroll, slp);

        int x = prefs.getInt("d0j_panel_x", dp(90));
        int y = prefs.getInt("d0j_panel_y", dp(110));
        try {
            wm.addView(root, baseParams(dp(360), dp(610), x, y));
            panelView = root;
            renderTab();
        } catch (Throwable e) {
            toast("Panel failed: " + String.valueOf(e.getMessage()));
        }
    }

    private void closePanel() {
        if (panelView == null) return;
        try {
            wm.removeView(panelView);
        } catch (Throwable ignored) {
        }
        panelView = null;
        content = null;
    }

    private final class PanelDrag implements View.OnTouchListener {
        private final View target;
        private float startX, startY;
        private int initX, initY;

        PanelDrag(View target) {
            this.target = target;
        }

        @Override
        public boolean onTouch(View v, MotionEvent e) {
            if (e.getAction() == MotionEvent.ACTION_DOWN) {
                startX = e.getRawX();
                startY = e.getRawY();
                WindowManager.LayoutParams p = (WindowManager.LayoutParams) target.getLayoutParams();
                initX = p.x;
                initY = p.y;
                return true;
            }
            if (e.getAction() == MotionEvent.ACTION_MOVE) {
                try {
                    WindowManager.LayoutParams p = (WindowManager.LayoutParams) target.getLayoutParams();
                    p.x = initX + (int) (e.getRawX() - startX);
                    p.y = initY + (int) (e.getRawY() - startY);
                    wm.updateViewLayout(target, p);
                } catch (Throwable ignored) {
                }
                return true;
            }
            if (e.getAction() == MotionEvent.ACTION_UP) {
                WindowManager.LayoutParams p = (WindowManager.LayoutParams) target.getLayoutParams();
                prefs.edit().putInt("d0j_panel_x", p.x).putInt("d0j_panel_y", p.y).apply();
                return true;
            }
            return false;
        }
    }

    // --------------------------------------------------------------- render
    private void renderTab() {
        if (content == null) return;
        content.removeAllViews();
        if ("status".equals(tab)) renderStatus();
        else if ("auto".equals(tab)) renderAuto();
        else if ("eightball".equals(tab)) renderEightBall();
        else if ("lines".equals(tab)) renderLines();
        else if ("queue".equals(tab)) renderQueue();
        else renderSettings();
    }

    private void renderStatus() {
        section("Session");
        row("Client status", prefs.getBoolean("session_active", false) ? "ACTIVE" : "IDLE");
        row("Target", GAME);
        row("In-window controls", "Inactive (Android 17 blocked)");
        row("System overlay", "ACTIVE · floating logo + panel");
        section("Quick Actions");
        LinearLayout grid = new LinearLayout(this);
        grid.setOrientation(LinearLayout.HORIZONTAL);
        Button launch = action("LAUNCH 8BP", new View.OnClickListener() {
            @Override public void onClick(View v) { launchGame(); }
        });
        Button test = action("RUN TEST", new View.OnClickListener() {
            @Override public void onClick(View v) { runQuickTest(); }
        });
        grid.addView(launch, rowParams());
        grid.addView(test, rowParams());
        content.addView(grid);
        LinearLayout grid2 = new LinearLayout(this);
        grid2.setOrientation(LinearLayout.HORIZONTAL);
        Button stop = action("STOP", new View.OnClickListener() {
            @Override public void onClick(View v) { stopSelf(); }
        });
        Button lineTest = action("LINE TEST", new View.OnClickListener() {
            @Override public void onClick(View v) { showPreview = true; tab = "lines"; renderTab(); }
        });
        grid2.addView(stop, rowParams());
        grid2.addView(lineTest, rowParams());
        content.addView(grid2);
        section("Quick Test");
        BoxView box = new BoxView(this, testResult);
        content.addView(box, boxParams());
    }

    private void renderAuto() {
        section("Auto Play Settings");
        addToggle("Enable auto play", "autoPlay", false, true);
        addChips("Auto play mode", "autoPlayMode",
                new String[]{"Pro Fast", "Pro Player", "Fast Mode"}, "Pro Player");
        section("Break Settings");
        addToggle("Failed break", "failedBreak", false, false);
        section("Live Feedback");
        row("Temp notifications", cfgBool("tempNotifications", true) ? "Enabled" : "Disabled");
        addAction("RUN RATIMODA", new View.OnClickListener() {
            @Override public void onClick(View v) { scriptRequest("autoplay-ratimoda"); }
        });
        addAction("STOP", new View.OnClickListener() {
            @Override public void onClick(View v) { setCfgBool("autoPlay", false); renderTab(); toast("Auto play OFF"); }
        });
        addAction("START / STOP LIVE AUTO", new View.OnClickListener() {
            @Override public void onClick(View v) {
                boolean next = !prefs.getBoolean("overlay_live_auto", false);
                prefs.edit().putBoolean("overlay_live_auto", next).apply();
                scriptRequest("live-auto");
                toast("Live auto request " + (next ? "START" : "STOP"));
            }
        });
        note("Script engine targets these keys. State is real; script execution arrives in Phase 2.");
    }

    private void renderEightBall() {
        section("8 Ball Play Settings");
        addToggle("Prioritize 9th ball", "prioritize9", false, false);
        addToggle("Paralysis opponent turn", "paralysisOpponent", false, false);
        addToggle("Clean up shot", "cleanUpShot", false, false);
        section("Golden Shot Settings");
        addChips("Golden shot target", "goldenTarget", new String[]{"1", "2", "3", "4"}, "1");
        note("You can pick where the golden shot lands in auto play, from center [1] to last ring [4].");
    }

    private void renderLines() {
        section("Pocket Display");
        addToggle("Show pockets", "showPockets", true, true);
        section("Basic Settings");
        addToggle("Show lines", "showLines", true, true);
        addToggle("Keep lines after shot", "keepLines", true, false);
        addToggle("Power lock", "powerLock", false, false);
        section("Other Settings");
        addSlider("Default power", "power", 0, 100, 74);
        section("Line Prediction");
        addSlider("Spin", "lineSpin", -100, 100, 0);
        addSlider("Line opacity", "lineOpacity", 10, 100, 85);
        addSlider("Guide opacity", "guideOpacity", 10, 100, 70);
        if (showPreview) {
            LinePreviewView preview = new LinePreviewView(this, true);
            content.addView(preview, boxParams());
        }
        addAction("RUN ALL LINES", new View.OnClickListener() {
            @Override public void onClick(View v) { scriptRequest("prediction-lines"); }
        });
        addAction("OPEN DEMO", new View.OnClickListener() {
            @Override public void onClick(View v) { openClient(); }
        });
        addAction("START / STOP LIVE LINES", new View.OnClickListener() {
            @Override public void onClick(View v) {
                boolean next = !prefs.getBoolean("overlay_live_lines", false);
                prefs.edit().putBoolean("overlay_live_lines", next).apply();
                scriptRequest("live-lines");
                toast("Live lines request " + (next ? "START" : "STOP"));
            }
        });
        note("Local preview only. Real game lines need the native VM engine.");
    }

    private void renderQueue() {
        section("Auto Queue");
        addToggle("Auto queue", "autoQueue", false, true);
        addChips("Queue count / mode", "queueMode", new String[]{"ONE", "SESSION", "INFINITE"}, "ONE");
        addSlider("Match limit", "matchLimit", 1, 20, 3);
        addSliderScaled("Delay", "queueDelay", 5, 100, 20, 10);
        addSliderScaled("Jitter", "jitter", 0, 20, 4, 10);
        addSlider("Retries", "retries", 0, 5, 2);
        addToggle("Stop on manual input", "stopOnManual", true, false);
        section("Queue Table");
        addChips("Select table", "queueTable",
                new String[]{"London", "Moscow", "Beijing", "Barcelona"}, "London");
        row("Selected queue table", cfgStr("queueTable", "London"));
        row("Queue state / phase", "IDLE");
        note("Queue settings are real config state. Real in-game navigation needs a Phase 2 script + game bridge.");
    }

    private void renderSettings() {
        section("Foundation Check");
        addAction("RUN FOUNDATION CHECK", new View.OnClickListener() {
            @Override public void onClick(View v) { runFoundationCheck(); }
        });
        if (foundationReport != null && foundationReport.length() > 0) {
            TextView report = new TextView(this);
            report.setText(foundationReport);
            report.setTextColor(Color.rgb(180, 255, 190));
            report.setTextSize(10f);
            report.setBackgroundColor(Color.rgb(6, 20, 10));
            report.setPadding(dp(8), dp(8), dp(8), dp(8));
            content.addView(report, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT));
        }
        section("Shizuku / Live Screen");
        row("Shizuku", D0JShizuku.status());
        row("Permission", D0JShizuku.permission());
        row("Capture", screenInfo);
        String shizEvent = D0JShizuku.consumeEvent();
        if (shizEvent != null && shizEvent.length() > 0) row("Last event", shizEvent);

        LinearLayout shizGrid = new LinearLayout(this);
        shizGrid.setOrientation(LinearLayout.HORIZONTAL);
        Button openShizuku = action("OPEN SHIZUKU", new View.OnClickListener() {
            @Override public void onClick(View v) { openShizukuApp(); }
        });
        Button requestShizuku = action("REQUEST SHIZUKU", new View.OnClickListener() {
            @Override public void onClick(View v) { requestShizukuPermission(); }
        });
        shizGrid.addView(openShizuku, rowParams());
        shizGrid.addView(requestShizuku, rowParams());
        content.addView(shizGrid);

        LinearLayout testGrid = new LinearLayout(this);
        testGrid.setOrientation(LinearLayout.HORIZONTAL);
        Button shellTest = action("TEST SHELL", new View.OnClickListener() {
            @Override public void onClick(View v) { runShellTest(); }
        });
        Button capture = action("CAPTURE 8BP", new View.OnClickListener() {
            @Override public void onClick(View v) { runScreenCapture(); }
        });
        testGrid.addView(shellTest, rowParams());
        testGrid.addView(capture, rowParams());
        content.addView(testGrid);

        BoxView shellBox = new BoxView(this, shellResult);
        content.addView(shellBox, boxParams());
        if (screenBitmap != null) {
            ImageView screen = new ImageView(this);
            screen.setScaleType(ImageView.ScaleType.FIT_CENTER);
            screen.setAdjustViewBounds(true);
            screen.setImageBitmap(screenBitmap);
            screen.setBackgroundColor(Color.rgb(4, 12, 6));
            content.addView(screen, imageParams());
        }
        note("Shell + screenshot run as Shizuku shell (uid 2000) / Sui root (uid 0). No 8BP memory read, no server bypass.");

        section("Table / State");
        addChips("Table profile", "tableProfile",
                new String[]{"London", "Moscow", "Beijing", "Barcelona"}, "London");
        row("Queue state / phase", prefs.getString("session_status", "IDLE"));
        row("Turn", "-");
        row("Result", "-");
        row("Power", cfgStr("power", "74") + "%");
        row("Aim error", "0.00");
        section("Client Behavior");
        row("Overlay permission", canDraw() ? "GRANTED" : "NOT GRANTED");
        addAction("OVERLAY PERM", new View.OnClickListener() {
            @Override public void onClick(View v) { openOverlaySettings(); }
        });
        addAction("NOTIFICATION PERM", new View.OnClickListener() {
            @Override public void onClick(View v) { openNotificationSettings(); }
        });
        addAction("USAGE ACCESS", new View.OnClickListener() {
            @Override public void onClick(View v) { openUsageSettings(); }
        });
        addToggle("Persistent notification", "notificationsEnabled", true, false);
        addToggle("Temp cheat notifications", "tempNotifications", true, false);
        addToggle("Run quick test on 8BP launch", "runTestOnLaunch", true, false);
        addToggle("Auto-stop when 8BP closes", "autoStopOnGameExit", false, false);
        section("Clean Build / A1");
        row("Home screen", "Clean — no cheat clutter");
        row("A1 policy", "No accessibility / no auto-back");
    }

    // ------------------------------------------------------------ ui helpers
    private void section(String title) {
        TextView t = new TextView(this);
        t.setText(title.toUpperCase());
        t.setTextColor(Color.rgb(57, 255, 20));
        t.setTextSize(12f);
        t.setTypeface(null, android.graphics.Typeface.BOLD);
        t.setPadding(dp(4), dp(10), dp(4), dp(4));
        content.addView(t);
    }

    private void row(String label, String value) {
        LinearLayout r = new LinearLayout(this);
        r.setOrientation(LinearLayout.HORIZONTAL);
        TextView l = new TextView(this);
        l.setText(label);
        l.setTextColor(Color.rgb(180, 210, 185));
        l.setTextSize(11f);
        l.setLayoutParams(new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        TextView v = new TextView(this);
        v.setText(value);
        v.setTextColor(Color.rgb(235, 255, 238));
        v.setTextSize(11f);
        r.addView(l);
        r.addView(v);
        content.addView(r);
    }

    private void note(String text) {
        TextView t = new TextView(this);
        t.setText(text);
        t.setTextColor(Color.rgb(150, 180, 155));
        t.setTextSize(10f);
        t.setPadding(dp(4), dp(6), dp(4), dp(6));
        content.addView(t);
    }

    private Button tinyButton(String text) {
        Button b = new Button(this);
        b.setText(text);
        b.setTextSize(11f);
        b.setAllCaps(false);
        b.setMinimumHeight(0);
        b.setPadding(dp(7), dp(3), dp(7), dp(3));
        b.setTextColor(Color.rgb(57, 255, 20));
        b.setBackgroundColor(Color.rgb(12, 42, 20));
        return b;
    }

    private Button action(String text, View.OnClickListener click) {
        Button b = tinyButton(text);
        b.setTextSize(11f);
        b.setOnClickListener(click);
        return b;
    }

    private void addAction(String text, View.OnClickListener click) {
        Button b = action(text, click);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = dp(4);
        content.addView(b, lp);
    }

    private LinearLayout.LayoutParams rowParams() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f);
        lp.rightMargin = dp(3);
        return lp;
    }

    private LinearLayout.LayoutParams boxParams() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(170));
        lp.topMargin = dp(6);
        return lp;
    }

    private LinearLayout.LayoutParams imageParams() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(230));
        lp.topMargin = dp(6);
        return lp;
    }

    private void addToggle(final String label, final String key, boolean def, final boolean chip) {
        LinearLayout r = new LinearLayout(this);
        r.setOrientation(LinearLayout.HORIZONTAL);
        r.setGravity(android.view.Gravity.CENTER_VERTICAL);
        TextView l = new TextView(this);
        l.setText(label);
        l.setTextColor(Color.rgb(210, 235, 215));
        l.setTextSize(11f);
        l.setLayoutParams(new LinearLayout.LayoutParams(0,
                LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        final Button b = tinyButton(cfgBool(key, def) ? "ON" : "OFF");
        b.setTextColor(cfgBool(key, def) ? Color.rgb(57, 255, 20) : Color.rgb(200, 210, 200));
        b.setBackgroundColor(cfgBool(key, def) ? Color.rgb(10, 52, 22) : Color.rgb(26, 30, 26));
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean next = !cfgBool(key, def);
                setCfgBool(key, next);
                b.setText(next ? "ON" : "OFF");
                b.setTextColor(next ? Color.rgb(57, 255, 20) : Color.rgb(200, 210, 200));
                b.setBackgroundColor(next ? Color.rgb(10, 52, 22) : Color.rgb(26, 30, 26));
                if (chip && next) setChipKey(key, true);
                toast(label + " " + (next ? "ON" : "OFF"));
            }
        });
        r.addView(l);
        r.addView(b);
        content.addView(r);
    }

    private void addChips(String label, final String key, String[] options, String def) {
        TextView l = new TextView(this);
        l.setText(label);
        l.setTextColor(Color.rgb(180, 210, 185));
        l.setTextSize(11f);
        l.setPadding(dp(4), dp(8), dp(4), dp(2));
        content.addView(l);
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        String current = cfgStr(key, def);
        for (String opt : options) {
            final String value = opt;
            Button b = tinyButton(opt);
            b.setTextSize(10f);
            boolean active = value.equals(current);
            b.setTextColor(active ? Color.rgb(57, 255, 20) : Color.rgb(180, 200, 180));
            b.setBackgroundColor(active ? Color.rgb(10, 52, 22) : Color.rgb(24, 34, 25));
            b.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    setCfgStr(key, value);
                    renderTab();
                    toast(label + ": " + value);
                }
            });
            row.addView(b, rowParams());
        }
        content.addView(row);
    }

    private void addSlider(final String label, final String key, final int min, final int max, int def) {
        addSliderScaled(label, key, min, max, def, 1);
    }

    private void addSliderScaled(final String label, final String key, final int min,
                                 final int max, int def, final int scale) {
        final TextView value = new TextView(this);
        value.setTextColor(Color.rgb(180, 210, 185));
        value.setTextSize(11f);
        SeekBar bar = new SeekBar(this);
        bar.setMax(max - min);
        int current = cfgInt(key, def);
        bar.setProgress(current - min);
        value.setText(label + ": " + formatScaled(current, scale));
        bar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override public void onProgressChanged(SeekBar s, int progress, boolean fromUser) {
                int v = min + progress;
                value.setText(label + ": " + formatScaled(v, scale));
            }

            @Override public void onStartTrackingTouch(SeekBar s) {
            }

            @Override public void onStopTrackingTouch(SeekBar s) {
                int v = min + s.getProgress();
                setCfgInt(key, v);
            }
        });
        content.addView(value);
        content.addView(bar);
    }

    private String formatScaled(int value, int scale) {
        if (scale == 1) return String.valueOf(value);
        return String.valueOf(value / scale) + "." + Math.abs(value % scale);
    }

    // --------------------------------------------------------------- actions
    private void scriptRequest(String name) {
        prefs.edit().putLong("overlay_script_" + name, System.currentTimeMillis()).apply();
        toast(name + " REQUEST SENT · script engine in Phase 2");
    }

    private void runQuickTest() {
        boolean installed = getPackageManager().getLaunchIntentForPackage(GAME) != null;
        int keyCount = 0;
        for (String k : prefs.getAll().keySet()) {
            if (k.startsWith("config_")) keyCount++;
        }
        testResult = "OVERLAY: " + (canDraw() ? "PASS" : "FAIL")
                + " · GAME INSTALLED: " + (installed ? "PASS" : "FAIL")
                + " · CONFIG KEYS: " + keyCount
                + " · RESULT: " + (canDraw() && installed ? "PASS" : "CHECK");
        toast(testResult);
        if (panelView != null) renderTab();
    }

    private void runFoundationCheck() {
        foundationReport = D0JFoundation.report(this, prefs, canDraw());
        copyToClipboard(foundationReport);
        tab = "settings";
        renderTab();
        toast(D0JFoundation.summary(foundationReport));
    }

    private void copyToClipboard(String text) {
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("D0J Foundation", text));
        } catch (Throwable ignored) {
        }
    }

    private void openShizukuApp() {
        if (!D0JShizuku.openManager(this)) {
            toast("Shizuku not installed · install moe.shizuku.manager first");
        }
    }

    private void requestShizukuPermission() {
        if (!D0JShizuku.isAvailable()) {
            toast("Shizuku not running · start it in the Shizuku app first");
            return;
        }
        if (!D0JShizuku.canRequest()) {
            toast("Shizuku permission already " + D0JShizuku.permission());
            return;
        }
        D0JShizuku.requestPermission();
        toast("Approve D0J EnGine in Shizuku → Applications");
        renderTab();
    }

    private void runShellTest() {
        shellResult = "RUNNING · id via Shizuku ...";
        renderTab();
        new Thread(new Runnable() {
            @Override public void run() {
                final D0JShizuku.Result result = D0JShizuku.exec(
                        new String[]{"/system/bin/id"}, 8000);
                mainHandler.post(new Runnable() {
                    @Override public void run() {
                        shellResult = (result.ok ? "PASS · " : "FAIL · ") + result.text;
                        toast(result.ok ? "SHELL TEST PASS" : "SHELL TEST FAIL");
                        if (panelView != null) renderTab();
                    }
                });
            }
        }, "d0j-shell-test").start();
    }

    private void runScreenCapture() {
        screenInfo = "CAPTURING ...";
        renderTab();
        new Thread(new Runnable() {
            @Override public void run() {
                final D0JShizuku.Result result = D0JShizuku.captureScreen(12000);
                final Bitmap bitmap = result.ok && result.bytes.length > 0
                        ? BitmapFactory.decodeByteArray(result.bytes, 0, result.bytes.length)
                        : null;
                mainHandler.post(new Runnable() {
                    @Override public void run() {
                        screenBitmap = bitmap;
                        screenInfo = bitmap != null
                                ? bitmap.getWidth() + "x" + bitmap.getHeight() + " · " + result.text
                                : "FAIL · " + result.text;
                        toast(bitmap != null ? "SCREEN CAPTURE PASS" : "SCREEN CAPTURE FAIL");
                        if (panelView != null) renderTab();
                    }
                });
            }
        }, "d0j-screen-capture").start();
    }

    private void launchGame() {
        Intent intent = getPackageManager().getLaunchIntentForPackage(GAME);
        if (intent == null) {
            toast(GAME + " not installed");
            return;
        }
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        try {
            startActivity(intent);
            toast("8 Ball Pool launched externally");
        } catch (Throwable e) {
            toast("Launch failed: " + String.valueOf(e.getMessage()));
        }
    }

    private void openClient() {
        Intent intent = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (intent == null) return;
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        try {
            startActivity(intent);
        } catch (Throwable ignored) {
        }
    }

    private void openOverlaySettings() {
        if (Build.VERSION.SDK_INT < 23) return;
        try {
            Intent i = new Intent(Settings.ACTION_MANAGE_OVERLAY_PERMISSION,
                    Uri.parse("package:" + getPackageName()));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
        } catch (Throwable e) {
            toast("Overlay settings failed: " + String.valueOf(e.getMessage()));
        }
    }

    private void openNotificationSettings() {
        try {
            Intent i;
            if (Build.VERSION.SDK_INT >= 26) {
                i = new Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS);
                i.putExtra(Settings.EXTRA_APP_PACKAGE, getPackageName());
            } else {
                i = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
                        Uri.parse("package:" + getPackageName()));
            }
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
        } catch (Throwable e) {
            toast("Notification settings failed");
        }
    }

    private void openUsageSettings() {
        try {
            Intent i = new Intent(Settings.ACTION_USAGE_ACCESS_SETTINGS);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
        } catch (Throwable e) {
            toast("Usage settings failed");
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
            Notification n = new Notification.Builder(this, CHANNEL_ID)
                    .setContentTitle("D0J EnGine · SNAKE ENGINE")
                    .setContentText("Floating cheat menu active above 8 Ball Pool")
                    .setSmallIcon(android.R.drawable.ic_dialog_info)
                    .setContentIntent(pending)
                    .build();
            startForeground(NOTIFICATION_ID, n);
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
        D0JFoundation.markDead();
        if (panelView != null && wm != null) {
            try {
                wm.removeView(panelView);
            } catch (Throwable ignored) {
            }
        }
        if (chipView != null && wm != null) {
            try {
                wm.removeView(chipView);
            } catch (Throwable ignored) {
            }
        }
        if (iconView != null && wm != null) {
            try {
                wm.removeView(iconView);
            } catch (Throwable ignored) {
            }
        }
        panelView = null;
        chipView = null;
        iconView = null;
        super.onDestroy();
    }

    // ------------------------------------------------------- mini table view
    private static final class BoxView extends TextView {
        BoxView(Context c, String text) {
            super(c);
            setText(text);
            setTextColor(Color.rgb(180, 255, 190));
            setTextSize(11f);
            setBackgroundColor(Color.rgb(6, 20, 10));
            setPadding(10, 10, 10, 10);
        }
    }

    private static final class LinePreviewView extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final boolean lines;

        LinePreviewView(Context c, boolean showLines) {
            super(c);
            lines = showLines;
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
            paint.setStrokeWidth(6);
            canvas.drawRect(6, 6, w - 6, h - 6, paint);
            paint.setStyle(Paint.Style.FILL);
            float[] pockets = {0.16f, 0.16f, 0.5f, 0.1f, 0.84f, 0.16f,
                    0.1f, 0.5f, 0.9f, 0.5f, 0.16f, 0.84f, 0.5f, 0.9f, 0.84f, 0.84f};
            paint.setColor(Color.rgb(90, 120, 100));
            for (int i = 0; i < pockets.length; i += 2) {
                canvas.drawCircle(w * pockets[i], h * pockets[i + 1], 7, paint);
            }
            float[][] balls = {{0.5f, 0.66f}, {0.36f, 0.4f}, {0.64f, 0.36f}};
            int[] colors = {Color.WHITE, Color.rgb(240, 190, 40), Color.rgb(30, 90, 220)};
            for (int i = 0; i < balls.length; i++) {
                paint.setColor(colors[i]);
                canvas.drawCircle(w * balls[i][0], h * balls[i][1], 9, paint);
            }
            if (lines) {
                paint.setColor(Color.rgb(57, 255, 20));
                paint.setStrokeWidth(2);
                float cx = w * 0.5f;
                float cy = h * 0.66f;
                for (int i = 1; i < balls.length; i++) {
                    float bx = w * balls[i][0];
                    float by = h * balls[i][1];
                    canvas.drawLine(cx, cy, bx, by, paint);
                    canvas.drawLine(bx, by, w * (i == 1 ? 0.16f : 0.84f), h * 0.16f, paint);
                }
            }
        }
    }
}
