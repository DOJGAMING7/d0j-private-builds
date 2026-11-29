package com.d0j.bridge;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Application;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Build;
import android.os.Bundle;
import android.os.Debug;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.util.Base64;
import android.view.Gravity;
import android.view.PixelCopy;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;

/**
 * Phase A bridge for 8 Ball Pool 56.35.0.
 *
 * Local-only. No SHIZUKU, no root, no ptrace, no memory edits, no shot input.
 * Exposes HELLO / PING / GET_CAPS / GET_TABLE / GET_SCREEN / SCAN_CLASSES.
 */
public final class D0JBridge {
    public static final String SOCKET_NAME = "d0j_8bp_bridge_a";
    public static final String TOKEN = "D0J-8BP-BRIDGE-A-20261129";
    public static final String GAME_VERSION = "56.35.0";

    private static final String BUILD_ID = "8bp-bridge-a4";
    private static final long STARTED_AT = System.currentTimeMillis();

    private static volatile Application app;
    private static volatile WeakReference<Activity> currentActivity = new WeakReference<Activity>(null);
    private static volatile boolean started;

    private D0JBridge() {}

    public static void init(Context context) {
        if (started) return;
        started = true;
        try {
            Context ctx = context != null ? context.getApplicationContext() : null;
            if (ctx instanceof Application) {
                app = (Application) ctx;
                app.registerActivityLifecycleCallbacks(new Application.ActivityLifecycleCallbacks() {
                    @Override public void onActivityCreated(Activity a, Bundle b) {}
                    @Override public void onActivityStarted(Activity a) {}
                    @Override public void onActivityResumed(Activity a) {
                        currentActivity = new WeakReference<Activity>(a);
                        attachPanel(a);
                    }
                    @Override public void onActivityPaused(Activity a) {}
                    @Override public void onActivityStopped(Activity a) {}
                    @Override public void onActivitySaveInstanceState(Activity a, Bundle b) {}
                    @Override public void onActivityDestroyed(Activity a) {}
                });
            }
            new Thread(new Runnable() {
                @Override public void run() { serve(); }
            }, "d0j-bridge-server").start();
        } catch (Throwable ignored) {
            // The game must continue even if the bridge cannot start.
        }
    }

    /** Tiny runtime test button; no manifest or resource changes. */
    private static void attachPanel(final Activity a) {
        try {
            if (a == null || !a.getClass().getName().startsWith("com.miniclip.eightballpool")) return;
            View decor = a.getWindow().getDecorView();
            if (!(decor instanceof ViewGroup)) return;
            final ViewGroup root = (ViewGroup) decor;
            for (int i = 0; i < root.getChildCount(); i++) {
                if ("d0j_bridge_panel".equals(root.getChildAt(i).getTag())) return;
            }
            Button button = new Button(a);
            button.setTag("d0j_bridge_panel");
            button.setText("D0J BRIDGE");
            button.setTextSize(10f);
            button.setAlpha(0.82f);
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(a, 104), dp(a, 34));
            lp.gravity = Gravity.TOP | Gravity.START;
            lp.setMargins(dp(a, 8), dp(a, 8), 0, 0);
            button.setOnClickListener(new android.view.View.OnClickListener() {
                @Override public void onClick(android.view.View v) { showDialog(a); }
            });
            root.addView(button, lp);
        } catch (Throwable ignored) {
        }
    }

    private static void showDialog(final Activity a) {
        try {
            final LinearLayout box = new LinearLayout(a);
            box.setOrientation(LinearLayout.VERTICAL);
            box.setPadding(dp(a, 12), dp(a, 12), dp(a, 12), dp(a, 12));
            final TextView text = new TextView(a);
            text.setTextSize(12f);
            text.setText("Querying bridge...");
            final Button capture = new Button(a);
            capture.setText("GET_SCREEN");
            final ImageView image = new ImageView(a);
            image.setAdjustViewBounds(true);
            box.addView(text);
            box.addView(capture);
            box.addView(image);
            ScrollView scroll = new ScrollView(a);
            scroll.addView(box);
            final AlertDialog dialog = new AlertDialog.Builder(a)
                    .setTitle("D0J 8BP Bridge A")
                    .setView(scroll)
                    .setPositiveButton("CLOSE", null)
                    .create();
            dialog.show();
            new Thread(new Runnable() {
                @Override public void run() {
                    final StringBuilder sb = new StringBuilder();
                    String[] cmds = {"HELLO", "PING", "GET_CAPS", "GET_TABLE", "SCAN_CLASSES"};
                    for (String c : cmds) sb.append(c).append(": ").append(clientQuery(c)).append("\n\n");
                    a.runOnUiThread(new Runnable() {
                        @Override public void run() { text.setText(sb.toString()); }
                    });
                }
            }, "d0j-bridge-ui").start();
            capture.setOnClickListener(new android.view.View.OnClickListener() {
                @Override public void onClick(android.view.View v) {
                    new Thread(new Runnable() {
                        @Override public void run() {
                            final String response = clientQuery("GET_SCREEN");
                            final String data = extractBase64(response);
                            a.runOnUiThread(new Runnable() {
                                @Override public void run() {
                                    if (data == null) {
                                        text.setText("GET_SCREEN: " + response + "\n\n" + text.getText());
                                        return;
                                    }
                                    try {
                                        byte[] bytes = Base64.decode(data, Base64.DEFAULT);
                                        Bitmap bmp = BitmapFactory.decodeByteArray(bytes, 0, bytes.length);
                                        if (bmp != null) {
                                            int maxW = dp(a, 320);
                                            float scale = Math.min(1f, (float) maxW / bmp.getWidth());
                                            image.setImageBitmap(Bitmap.createScaledBitmap(bmp,
                                                    Math.max(1, Math.round(bmp.getWidth() * scale)),
                                                    Math.max(1, Math.round(bmp.getHeight() * scale)), true));
                                        }
                                        text.setText("GET_SCREEN: OK · " + bytes.length + " bytes JPEG\n\n" + text.getText());
                                    } catch (Throwable t) {
                                        text.setText("GET_SCREEN decode error: " + t + "\n\n" + text.getText());
                                    }
                                }
                            });
                        }
                    }, "d0j-bridge-capture").start();
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static String clientQuery(String cmd) {
        LocalSocket socket = null;
        try {
            socket = new LocalSocket();
            socket.connect(new LocalSocketAddress(SOCKET_NAME, LocalSocketAddress.Namespace.ABSTRACT));
            OutputStream out = socket.getOutputStream();
            out.write(("TOKEN " + TOKEN + "\n" + cmd + "\n").getBytes(StandardCharsets.UTF_8));
            out.flush();
            BufferedReader in = new BufferedReader(new InputStreamReader(socket.getInputStream(), StandardCharsets.UTF_8));
            in.readLine();
            String response = in.readLine();
            return response == null ? "NO_RESPONSE" : response;
        } catch (Throwable t) {
            return "ERROR: " + t;
        } finally {
            close(socket);
        }
    }

    private static String extractBase64(String json) {
        if (json == null) return null;
        String key = "\"data\":\"";
        int i = json.indexOf(key);
        if (i < 0) return null;
        i += key.length();
        int j = json.indexOf('"', i);
        return j < 0 ? null : json.substring(i, j);
    }

    private static int dp(Context c, int value) {
        return Math.round(value * c.getResources().getDisplayMetrics().density);
    }

    private static void serve() {
        try {
            LocalServerSocket server = new LocalServerSocket(SOCKET_NAME);
            while (true) {
                LocalSocket socket = null;
                try {
                    socket = server.accept();
                    handle(socket);
                } catch (Throwable t) {
                    close(socket);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static void handle(LocalSocket socket) {
        BufferedReader in = null;
        OutputStream out = null;
        try {
            in = new BufferedReader(new InputStreamReader(socket.getInputStream(), StandardCharsets.UTF_8));
            out = socket.getOutputStream();
            String auth = in.readLine();
            if (auth == null || !("TOKEN " + TOKEN).equals(auth.trim())) {
                write(out, "{\"ok\":false,\"error\":\"AUTH_FAILED\"}");
                return;
            }
            write(out, "{\"ok\":true,\"cmd\":\"AUTH\",\"build\":\"" + BUILD_ID + "\"}");
            String line;
            while ((line = in.readLine()) != null) {
                line = line.trim();
                if (line.isEmpty()) continue;
                String response;
                try {
                    response = dispatch(line);
                } catch (Throwable t) {
                    response = "{\"ok\":false,\"cmd\":\"" + json(line) + "\",\"error\":\"" + json(String.valueOf(t)) + "\"}";
                }
                write(out, response);
                if ("QUIT".equalsIgnoreCase(line)) break;
            }
        } catch (Throwable ignored) {
        } finally {
            close(socket);
        }
    }

    private static String dispatch(String cmd) throws Exception {
        if ("HELLO".equalsIgnoreCase(cmd)) {
            return "{\"ok\":true,\"cmd\":\"HELLO\",\"build\":\"" + BUILD_ID
                    + "\",\"gameVersion\":\"" + GAME_VERSION
                    + "\",\"pid\":" + Process.myPid() + ",\"uid\":" + Process.myUid()
                    + ",\"uptimeMs\":" + (System.currentTimeMillis() - STARTED_AT) + "}";
        }
        if ("PING".equalsIgnoreCase(cmd)) {
            return "{\"ok\":true,\"cmd\":\"PING\",\"pong\":true,\"uptimeMs\":"
                    + (System.currentTimeMillis() - STARTED_AT) + "}";
        }
        if ("GET_CAPS".equalsIgnoreCase(cmd)) {
            return "{\"ok\":true,\"cmd\":\"GET_CAPS\",\"version\":\"" + GAME_VERSION
                    + "\",\"transport\":\"LocalServerSocket\",\"token\":true"
                    + ",\"hello\":true,\"ping\":true,\"table\":false"
                    + ",\"screen\":true,\"scanClasses\":true"
                    + ",\"shoot\":false,\"autoplay\":false}";
        }
        if ("GET_TABLE".equalsIgnoreCase(cmd)) {
            Activity a = currentActivity.get();
            String activity = a == null ? "none" : a.getClass().getSimpleName();
            return "{\"ok\":true,\"cmd\":\"GET_TABLE\",\"activity\":\"" + json(activity)
                    + "\",\"state\":\"UNEXPOSED_NATIVE\""
                    + ",\"reason\":\"Phase A bridge does not read libgame state yet\""
                    + ",\"screenAvailable\":true"
                    + ",\"table\":{\"w\":0,\"h\":0},\"cue\":null"
                    + ",\"balls\":[],\"pockets\":[],\"turn\":\"unknown\"}";
        }
        if ("GET_SCREEN".equalsIgnoreCase(cmd)) {
            return "{\"ok\":true,\"cmd\":\"GET_SCREEN\",\"format\":\"JPEG\",\"data\":\""
                    + captureScreenBase64() + "\"}";
        }
        if ("SCAN_CLASSES".equalsIgnoreCase(cmd)) {
            return scanClasses();
        }
        if ("QUIT".equalsIgnoreCase(cmd)) {
            return "{\"ok\":true,\"cmd\":\"QUIT\"}";
        }
        return "{\"ok\":false,\"cmd\":\"" + json(cmd) + "\",\"error\":\"UNKNOWN_CMD\"}";
    }

    private static String scanClasses() {
        java.util.List<String> hits = new java.util.ArrayList<String>();
        try {
            String[] classes = (String[]) Class.forName("android.os.Debug")
                    .getMethod("getLoadedClasses").invoke(null);
            if (classes != null) {
                for (String c : classes) {
                    if (c == null) continue;
                    String low = c.toLowerCase(java.util.Locale.ROOT);
                    if (c.startsWith("com.d0j.") || low.contains("ball") || low.contains("pocket")
                            || low.contains("cue") || low.contains("table") || low.contains("eightball")) {
                        hits.add(c);
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        int n = Math.min(hits.size(), 120);
        StringBuilder sb = new StringBuilder();
        sb.append("{\"ok\":true,\"cmd\":\"SCAN_CLASSES\",\"count\":").append(n).append(",\"classes\":[");
        for (int i = 0; i < n; i++) {
            if (i > 0) sb.append(',');
            sb.append('"').append(json(hits.get(i))).append('"');
        }
        sb.append("]}");
        return sb.toString();
    }

    private static String captureScreenBase64() throws Exception {
        if (Build.VERSION.SDK_INT < 26) throw new IOException("PixelCopy requires API 26+");
        final Activity a = currentActivity.get();
        if (a == null) throw new IOException("NO_RESUMED_ACTIVITY");
        final Bitmap[] out = new Bitmap[1];
        final int[] status = new int[1];
        final CountDownLatch latch = new CountDownLatch(1);
        a.runOnUiThread(new Runnable() {
            @Override public void run() {
                try {
                    View view = a.getWindow().getDecorView();
                    int w = view.getWidth();
                    int h = view.getHeight();
                    if (w <= 0 || h <= 0) { latch.countDown(); return; }
                    float scale = Math.min(1f, Math.min(720f / w, 1280f / h));
                    int bw = Math.max(1, Math.round(w * scale));
                    int bh = Math.max(1, Math.round(h * scale));
                    final Bitmap bitmap = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
                    PixelCopy.request(a.getWindow(), bitmap, new PixelCopy.OnPixelCopyFinishedListener() {
                        @Override public void onPixelCopyFinished(int copyResult) {
                            status[0] = copyResult;
                            out[0] = bitmap;
                            latch.countDown();
                        }
                    }, new Handler(Looper.getMainLooper()));
                } catch (Throwable t) {
                    latch.countDown();
                }
            }
        });
        if (!latch.await(5, TimeUnit.SECONDS)) throw new IOException("PIXELCOPY_TIMEOUT");
        Bitmap bitmap = out[0];
        if (bitmap == null) throw new IOException("PIXELCOPY_NO_BITMAP");
        if (status[0] != PixelCopy.SUCCESS) throw new IOException("PIXELCOPY_RESULT_" + status[0]);
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        if (!bitmap.compress(Bitmap.CompressFormat.JPEG, 80, baos)) throw new IOException("ENCODE_FAILED");
        return Base64.encodeToString(baos.toByteArray(), Base64.NO_WRAP);
    }

    private static void write(OutputStream out, String s) throws IOException {
        out.write((s + "\n").getBytes(StandardCharsets.UTF_8));
        out.flush();
    }

    private static void close(LocalSocket socket) {
        if (socket != null) try { socket.close(); } catch (Throwable ignored) {}
    }

    private static String json(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t");
    }
}
