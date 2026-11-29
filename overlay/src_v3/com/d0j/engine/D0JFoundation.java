package com.d0j.engine;

import android.app.NotificationManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.InputStream;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Native, extensible foundation report for the D0J EnGine client.
 *
 * Step 1 checks live here. Step 2 can append checks with addExtraCheck()
 * without rebuilding the overlay menu.
 */
public final class D0JFoundation {
    private static final String GAME = "com.miniclip.eightballpool";
    private static final String SCRIPT = "public/assets/scripts/prediction-lines.js";
    private static final String REGISTRY = "public/assets/scripts/index.json";
    private static final List<String> EXTRA = new ArrayList<>();
    private static boolean alive = false;

    private D0JFoundation() {
    }

    public static void markAlive() {
        alive = true;
    }

    public static void markDead() {
        alive = false;
    }

    public static boolean isAlive() {
        return alive;
    }

    /** Step 2 (and later) checks can be appended without touching the menu. */
    public static void addExtraCheck(String line) {
        synchronized (EXTRA) {
            EXTRA.add(line);
        }
    }

    public static void clearExtraChecks() {
        synchronized (EXTRA) {
            EXTRA.clear();
        }
    }

    public static String summary(String report) {
        return report != null && report.contains("Result: Step 1 foundation PASS")
                ? "STEP1 FOUNDATION PASS" : "FOUNDATION: CHECK REPORT";
    }

    public static String report(Context ctx, SharedPreferences prefs, boolean canDraw) {
        List<String> out = new ArrayList<>();
        boolean all = true;
        String stamp = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.ROOT).format(new Date());

        out.add("D0J ENGINE · FOUNDATION REPORT");
        out.add("Time: " + stamp);
        out.add("Build: p1-foundation-check");
        out.add("");

        boolean overlay = canDraw && alive;
        out.add("OVERLAY PERMISSION: " + (canDraw ? "PASS" : "FAIL")
                + " (SYSTEM_ALERT_WINDOW " + (canDraw ? "granted" : "not granted") + ")");
        all &= canDraw;

        boolean installed = ctx.getPackageManager().getLaunchIntentForPackage(GAME) != null;
        out.add("GAME INSTALLED: " + (installed ? "PASS" : "FAIL") + " (" + GAME + ")");
        all &= installed;

        int keyCount = 0;
        for (String k : prefs.getAll().keySet()) {
            if (k.startsWith("config_")) keyCount++;
        }
        boolean writable;
        try {
            String probeKey = "config_d0j_probe";
            String previous = prefs.getString(probeKey, null);
            writable = prefs.edit().putString(probeKey, "1").commit();
            if (previous == null) prefs.edit().remove(probeKey).apply();
            else prefs.edit().putString(probeKey, previous).apply();
        } catch (Throwable ignored) {
            writable = false;
        }
        out.add("CONFIG KEYS: " + (keyCount > 10 && writable ? "PASS" : "FAIL")
                + " (" + keyCount + " config_* keys, write probe "
                + (writable ? "ok" : "failed") + ")");
        all &= keyCount > 10 && writable;

        byte[] script = null;
        byte[] registry = null;
        try {
            script = asset(ctx, SCRIPT);
            registry = asset(ctx, REGISTRY);
        } catch (Throwable ignored) {
        }
        out.add("SCRIPT ASSET: " + (script != null ? "PASS" : "FAIL")
                + " (prediction-lines.js" + (script == null ? "" : ", " + script.length + " bytes") + ")");
        all &= script != null;

        boolean hashOk = false;
        String expected = null;
        String actual = null;
        if (script != null) {
            try {
                actual = sha256(script);
                expected = registryHash(registry);
                hashOk = expected != null && expected.equalsIgnoreCase(actual);
            } catch (Throwable ignored) {
            }
        }
        out.add("SCRIPT HASH: " + (hashOk ? "PASS" : "FAIL")
                + (hashOk ? " (SHA-256 matches index.json)"
                : " (expected=" + expected + " actual=" + actual + ")"));
        all &= hashOk;

        String src = script == null ? "" : new String(script);
        boolean versionOk = src.contains("version: '3.0.0'")
                && src.contains("api.getTable")
                && src.contains("api.setLines");
        out.add("SCRIPT VERSION: " + (versionOk ? "PASS" : "FAIL")
                + " (v3.0.0 markers present)");
        all &= versionOk;

        boolean geometry = src.contains("api.planShots")
                && src.contains("api.predict")
                && src.contains("pockets.slice().sort")
                && src.contains("shotPower")
                && src.contains("shotSpin")
                && src.contains("balls.length");
        out.add("LINE GEOMETRY: " + (geometry ? "PASS" : "FAIL")
                + " (auto pocket + auto power + auto spin markers; 3-line proof via RUN ALL LINES)");
        all &= geometry;

        String crash = prefs.getString("last_crash", "");
        File crashFile = new File(ctx.getFilesDir(), "last_crash.txt");
        boolean clean = (crash == null || crash.trim().isEmpty())
                && !(crashFile.exists() && crashFile.length() > 0);
        out.add("CRASH MARKER: " + (clean ? "PASS" : "FAIL")
                + (clean ? " (last_crash empty)" : " (see last_crash.txt)"));
        all &= clean;

        out.add("OVERLAY SERVICE: " + (alive ? "PASS" : "FAIL")
                + " (icon / panel / chips host alive)");
        all &= alive;

        // Optional control-layer capability. It never gates Step 1 PASS.
        for (String line : D0JShizuku.reportLines()) out.add(line);

        boolean notifications = true;
        if (Build.VERSION.SDK_INT >= 24) {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            notifications = nm == null || nm.areNotificationsEnabled();
        }
        out.add("DEVICE GATES: " + (notifications ? "1/2" : "0/2")
                + " (Notification " + (notifications ? "GRANTED" : "DENIED")
                + ", VM hooks BLOCKED on Android 17 · informational)");

        synchronized (EXTRA) {
            if (EXTRA.isEmpty()) {
                out.add("STEP 2 CHECKS: PENDING — not built yet");
            } else {
                out.add("STEP 2 CHECKS:");
                for (String line : EXTRA) out.add("  " + line);
            }
        }

        out.add("");
        out.add("Result: Step 1 foundation " + (all ? "PASS" : "NOT PASS"));
        return join(out);
    }

    private static String join(List<String> lines) {
        StringBuilder b = new StringBuilder();
        for (String line : lines) b.append(line).append('\n');
        return b.toString();
    }

    private static byte[] asset(Context ctx, String path) throws Exception {
        InputStream in = ctx.getAssets().open(path);
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        in.close();
        return out.toByteArray();
    }

    private static String sha256(byte[] bytes) throws Exception {
        byte[] digest = MessageDigest.getInstance("SHA-256").digest(bytes);
        StringBuilder b = new StringBuilder();
        for (byte value : digest) b.append(String.format(Locale.ROOT, "%02x", value & 0xff));
        return b.toString();
    }

    private static String registryHash(byte[] json) {
        if (json == null) return null;
        String text = new String(json);
        Matcher m = Pattern.compile(
                "\"id\"\\s*:\\s*\"prediction-lines\".*?\"hash\"\\s*:\\s*\"([0-9a-fA-F]{64})\"",
                Pattern.DOTALL).matcher(text);
        return m.find() ? m.group(1) : null;
    }
}
