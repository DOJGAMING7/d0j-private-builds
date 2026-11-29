package com.d0j.engine;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.ParcelFileDescriptor;

import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.util.concurrent.FutureTask;
import java.util.concurrent.TimeUnit;

import moe.shizuku.server.IRemoteProcess;
import moe.shizuku.server.IShizukuService;
import rikka.shizuku.Shizuku;
import rikka.sui.Sui;

/**
 * Shizuku control-layer bridge.
 *
 * This does NOT read 8 Ball Pool memory. It exposes the safer shell route:
 * permission/status, shell command execution and live screen capture through
 * Shizuku's shell identity (uid 2000) or Sui/root (uid 0).
 */
public final class D0JShizuku {
    public static final int REQUEST_CODE = 7781;
    private static final String MANAGER = "moe.shizuku.manager";

    private static boolean initialized;
    private static boolean binderSeen;
    private static Context appContext;
    private static String lastEvent = "Shizuku not initialized";

    private static final Shizuku.OnBinderReceivedListener BINDER_RECEIVED =
            new Shizuku.OnBinderReceivedListener() {
                @Override
                public void onBinderReceived() {
                    binderSeen = true;
                    lastEvent = "Shizuku binder received";
                }
            };

    private static final Shizuku.OnBinderDeadListener BINDER_DEAD =
            new Shizuku.OnBinderDeadListener() {
                @Override
                public void onBinderDead() {
                    binderSeen = false;
                    lastEvent = "Shizuku binder disconnected";
                }
            };

    private static final Shizuku.OnRequestPermissionResultListener PERMISSION_RESULT =
            new Shizuku.OnRequestPermissionResultListener() {
                @Override
                public void onRequestPermissionResult(int requestCode, int grantResult) {
                    if (requestCode != REQUEST_CODE) return;
                    lastEvent = grantResult == PackageManager.PERMISSION_GRANTED
                            ? "Shizuku permission GRANTED"
                            : "Shizuku permission DENIED";
                }
            };

    private D0JShizuku() {
    }

    /** Safe to call from Application.onCreate and from the overlay service. */
    public static synchronized void init(Context context) {
        if (initialized) return;
        initialized = true;
        appContext = context.getApplicationContext();
        try {
            Sui.init(context.getPackageName());
        } catch (Throwable ignored) {
        }
        try {
            Shizuku.addBinderReceivedListenerSticky(BINDER_RECEIVED);
            Shizuku.addBinderDeadListener(BINDER_DEAD);
            Shizuku.addRequestPermissionResultListener(PERMISSION_RESULT);
        } catch (Throwable ignored) {
        }
    }

    public static boolean isAvailable() {
        try {
            return binderSeen || Shizuku.pingBinder();
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static String status() {
        if (!isAvailable()) {
            return managerInstalled() ? "WAITING (start Shizuku)" : "NONE (install Shizuku)";
        }
        try {
            int uid = Shizuku.getUid();
            if (uid == 0) return "ROOT";
            if (uid == 2000) return "SHELL (adb)";
            return "UID " + uid;
        } catch (Throwable ignored) {
            return "AVAILABLE (uid unknown)";
        }
    }

    public static String permission() {
        if (!isAvailable()) return "NOT AVAILABLE";
        try {
            return Shizuku.checkSelfPermission() == PackageManager.PERMISSION_GRANTED
                    ? "GRANTED" : "DENIED (approve in Shizuku)";
        } catch (Throwable ignored) {
            return "UNKNOWN";
        }
    }

    public static boolean canRequest() {
        return isAvailable() && "GRANTED".equals(permission()) == false;
    }

    public static void requestPermission() {
        try {
            Shizuku.requestPermission(REQUEST_CODE);
            lastEvent = "Shizuku permission request sent";
        } catch (Throwable e) {
            lastEvent = "Permission request failed: " + String.valueOf(e.getMessage());
        }
    }

    public static String consumeEvent() {
        String value = lastEvent;
        lastEvent = "";
        return value;
    }

    public static boolean openManager(Context context) {
        Intent intent = context.getPackageManager().getLaunchIntentForPackage(MANAGER);
        if (intent == null) return false;
        try {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean managerInstalled() {
        if (appContext == null) return false;
        try {
            appContext.getPackageManager().getApplicationInfo(MANAGER, 0);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Lines appended to the native foundation report. Shizuku is optional. */
    public static String[] reportLines() {
        return new String[]{
                "SHIZUKU: " + status(),
                "SHIZUKU PERMISSION: " + permission(),
                "SHELL INPUT: " + (isAvailable() && "GRANTED".equals(permission())
                        ? "READY via Shizuku newProcess" : "NOT READY"),
                "SCREENCAP: " + (isAvailable() && "GRANTED".equals(permission())
                        ? "READY via screencap -p" : "NOT READY"),
                "VM MEMORY: NOT ATTEMPTED (screenshot route preferred on Android 17)"
        };
    }

    public static final class Result {
        public final boolean ok;
        public final String text;
        public final byte[] bytes;

        private Result(boolean ok, String text, byte[] bytes) {
            this.ok = ok;
            this.text = text;
            this.bytes = bytes;
        }

        static Result fail(String message) {
            return new Result(false, message, new byte[0]);
        }

        static Result text(String message) {
            return new Result(true, message, new byte[0]);
        }

        static Result bytes(byte[] value) {
            return new Result(true, value.length + " bytes", value);
        }
    }

    /** Run a command as the Shizuku shell/root identity. */
    public static Result exec(String[] command, long timeoutMs) {
        if (!isAvailable()) return Result.fail("Shizuku binder not available");
        if (!"GRANTED".equals(permission())) return Result.fail("Shizuku permission not granted");

        final IRemoteProcess process;
        try {
            IShizukuService service = IShizukuService.Stub.asInterface(Shizuku.getBinder());
            if (service == null) return Result.fail("Shizuku service null");
            process = service.newProcess(command, null, null);
            if (process == null) return Result.fail("newProcess returned null");
        } catch (Throwable e) {
            return Result.fail("newProcess failed: " + String.valueOf(e.getMessage()));
        }

        final long deadline = System.currentTimeMillis() + timeoutMs;
        Thread killer = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(timeoutMs);
                    process.destroy();
                } catch (Throwable ignored) {
                }
            }
        });
        killer.setDaemon(true);
        killer.start();

        FutureTask<byte[]> stdout = new FutureTask<>(new Reader(process, deadline));
        FutureTask<byte[]> stderr = new FutureTask<>(new Reader(process, deadline, true));
        new Thread(stdout, "d0j-shizuku-out").start();
        new Thread(stderr, "d0j-shizuku-err").start();

        String outText = "";
        String errText = "";
        int exit = -1;
        try {
            byte[] out = stdout.get(timeoutMs + 2000, TimeUnit.MILLISECONDS);
            byte[] err = stderr.get(timeoutMs + 2000, TimeUnit.MILLISECONDS);
            outText = new String(out, "UTF-8").trim();
            errText = new String(err, "UTF-8").trim();
            try {
                exit = process.exitValue();
            } catch (Throwable ignored) {
            }
        } catch (Throwable e) {
            errText = String.valueOf(e.getMessage());
        } finally {
            killer.interrupt();
            try {
                process.destroy();
            } catch (Throwable ignored) {
            }
        }

        boolean ok = outText.length() > 0 || (exit == 0 && errText.length() == 0);
        String text = "exit=" + exit + (outText.length() > 0 ? " · " + outText : "")
                + (errText.length() > 0 ? " · err=" + errText : "");
        return new Result(ok, text, outText.getBytes());
    }

    /** Binary-safe screencap: stdout is a PNG, not text. */
    public static Result captureScreen(long timeoutMs) {
        if (!isAvailable()) return Result.fail("Shizuku binder not available");
        if (!"GRANTED".equals(permission())) return Result.fail("Shizuku permission not granted");

        final IRemoteProcess process;
        try {
            IShizukuService service = IShizukuService.Stub.asInterface(Shizuku.getBinder());
            if (service == null) return Result.fail("Shizuku service null");
            process = service.newProcess(new String[]{"screencap", "-p"}, null, null);
            if (process == null) return Result.fail("screencap process null");
        } catch (Throwable e) {
            return Result.fail("screencap failed: " + String.valueOf(e.getMessage()));
        }

        final long deadline = System.currentTimeMillis() + timeoutMs;
        Thread killer = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Thread.sleep(timeoutMs);
                    process.destroy();
                } catch (Throwable ignored) {
                }
            }
        });
        killer.setDaemon(true);
        killer.start();

        try {
            byte[] png = read(process.getInputStream(), deadline);
            boolean valid = png.length > 8 && png[0] == (byte) 0x89 && png[1] == 'P'
                    && png[2] == 'N' && png[3] == 'G';
            return valid ? Result.bytes(png) : Result.fail("not a PNG (" + png.length + " bytes)");
        } catch (Throwable e) {
            return Result.fail("capture error: " + String.valueOf(e.getMessage()));
        } finally {
            killer.interrupt();
            try {
                process.destroy();
            } catch (Throwable ignored) {
            }
        }
    }

    private static final class Reader implements java.util.concurrent.Callable<byte[]> {
        private final IRemoteProcess process;
        private final long deadline;
        private final boolean error;

        Reader(IRemoteProcess process, long deadline) {
            this(process, deadline, false);
        }

        Reader(IRemoteProcess process, long deadline, boolean error) {
            this.process = process;
            this.deadline = deadline;
            this.error = error;
        }

        @Override
        public byte[] call() {
            try {
                ParcelFileDescriptor pfd = error ? process.getErrorStream() : process.getInputStream();
                return pfd == null ? new byte[0] : read(pfd, deadline);
            } catch (Throwable ignored) {
                return new byte[0];
            }
        }
    }

    private static byte[] read(ParcelFileDescriptor pfd, long deadline) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        FileInputStream in = new FileInputStream(pfd.getFileDescriptor());
        try {
            byte[] buf = new byte[8192];
            while (out.size() < 32 * 1024 * 1024 && System.currentTimeMillis() < deadline) {
                int n = in.read(buf);
                if (n < 0) break;
                if (n > 0) out.write(buf, 0, n);
            }
        } finally {
            in.close();
        }
        return out.toByteArray();
    }
}
