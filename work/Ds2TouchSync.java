package com.android.server.display;

import android.content.Context;
import android.content.Intent;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.hardware.display.DisplayManager;
import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.IBinder;
import android.os.PowerManager;
import android.os.SystemClock;
import android.util.Log;
import android.view.Display;
import android.view.InputDevice;
import android.view.KeyEvent;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

public final class Ds2TouchSync {
    private static final String TAG = "Ds2TouchSync";
    private static final String DS2_UNIQUE_ID = "local:4";
    private static final String PILL_SOCKET = "ds2pill_cmd";
    private static final String BRIDGE_SOCKET = "ds2bridge_cmd";
    private static final String ACTION_CMD = "com.lgvelvet.ds2pill.CMD";

    private static final int EV_SYN = 0x00;
    private static final int EV_KEY = 0x01;
    private static final int EV_ABS = 0x03;
    private static final int SYN_REPORT = 0x00;
    private static final int BTN_TOUCH = 0x14a;
    private static final int ABS_MT_SLOT = 0x2f;
    private static final int ABS_MT_POSITION_X = 0x35;
    private static final int ABS_MT_POSITION_Y = 0x36;
    private static final int ABS_MT_TRACKING_ID = 0x39;

    private static final int DS_W = 1080;
    private static final int DS_H = 2460;

    private static volatile boolean sStarted = false;
    public static volatile boolean sManualOff = false;

    private Ds2TouchSync() {}

    public static void start(final Context ctx) {
        if (sStarted || ctx == null) return;
        sStarted = true;
        startBridgeCmdServer(ctx);
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                runLoop(ctx);
            }
        }, "Ds2TouchSync");
        t.setDaemon(true);
        t.start();
        Log.i(TAG, "started");
    }

    private static void startBridgeCmdServer(final Context ctx) {
        Thread srv = new Thread(new Runnable() {
            @Override
            public void run() {
                LocalServerSocket server = null;
                try {
                    server = new LocalServerSocket(BRIDGE_SOCKET);
                    Log.i(TAG, "LocalServerSocket listening: " + BRIDGE_SOCKET);
                    while (true) {
                        LocalSocket client = server.accept();
                        try {
                            BufferedReader br = new BufferedReader(new InputStreamReader(client.getInputStream()));
                            String cmd = br.readLine();
                            if (cmd != null) {
                                cmd = cmd.trim();
                                if ("DS2_OFF".equals(cmd)) {
                                    sManualOff = true;
                                    Class.forName("com.android.server.display.Ds2PanelPower")
                                            .getMethod("powerOff", Context.class)
                                            .invoke(null, ctx);
                                    Log.i(TAG, "manual DS2_OFF");
                                } else if ("DS2_ON".equals(cmd)) {
                                    sManualOff = false;
                                    Class.forName("com.android.server.display.Ds2PanelPower")
                                            .getMethod("powerOn", Context.class)
                                            .invoke(null, ctx);
                                    Log.i(TAG, "manual DS2_ON");
                                }
                            }
                        } catch (Throwable ignored) {
                        } finally {
                            try { client.close(); } catch (Throwable ignored) {}
                        }
                    }
                } catch (Throwable t) {
                    Log.e(TAG, "bridge cmd server error", t);
                } finally {
                    if (server != null) {
                        try { server.close(); } catch (Throwable ignored) {}
                    }
                }
            }
        }, "Ds2BridgeCmd");
        srv.setDaemon(true);
        srv.start();
    }

    private static void runLoop(Context ctx) {
        while (true) {
            try {
                Display ds2 = findDs2(ctx);
                String devPath = findTouchEventPath();
                if (ds2 == null || ds2.getState() != Display.STATE_ON || devPath == null) {
                    Thread.sleep(1000);
                    continue;
                }
                readInputLoop(ctx, devPath);
            } catch (Throwable t) {
                Log.e(TAG, "loop error", t);
            }
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                return;
            }
        }
    }

    private static void readInputLoop(Context ctx, String devPath) throws Exception {
        Log.i(TAG, "listening on " + devPath);
        FileInputStream fis = new FileInputStream(devPath);
        try {
            byte[] buf = new byte[24 * 16];
            ByteBuffer bb = ByteBuffer.wrap(buf).order(ByteOrder.LITTLE_ENDIAN);
            int curSlot = 0;
            boolean inTouch = false;
            boolean hasX = false;
            boolean hasY = false;
            boolean gestureHandled = false;
            int downX = 0, downY = 0, curX = 0, curY = 0;
            int stillRefX = 0, stillRefY = 0;
            long downTime = 0;
            long stillTime = 0;
            long lastKeepAliveMs = 0;

            while (true) {
                int n = fis.read(buf);
                if (n <= 0) break;
                int count = n / 24;
                long now = SystemClock.uptimeMillis();
                if (now - lastKeepAliveMs >= 900) {
                    lastKeepAliveMs = now;
                    keepMainDisplayAwake(ctx, now);
                }

                for (int i = 0; i < count; i++) {
                    int off = i * 24;
                    int type = bb.getShort(off + 16) & 0xFFFF;
                    int code = bb.getShort(off + 18) & 0xFFFF;
                    int val = bb.getInt(off + 20);

                    if (type == EV_ABS) {
                        if (code == ABS_MT_SLOT) {
                            curSlot = val;
                        } else if (curSlot == 0) {
                            if (code == ABS_MT_TRACKING_ID) {
                                if (val >= 0) {
                                    inTouch = true;
                                    hasX = false;
                                    hasY = false;
                                    gestureHandled = false;
                                    downTime = now;
                                    stillTime = now;
                                } else if (inTouch) {
                                    inTouch = false;
                                    if (!gestureHandled && hasX && hasY) {
                                        handleGestureLift(ctx, downX, downY, curX, curY, now - downTime);
                                    }
                                }
                            } else if (code == ABS_MT_POSITION_X) {
                                if (!hasX) { downX = val; stillRefX = val; hasX = true; }
                                curX = val;
                                if (Math.abs(curX - stillRefX) > 28) {
                                    stillRefX = curX;
                                    stillTime = now;
                                }
                            } else if (code == ABS_MT_POSITION_Y) {
                                if (!hasY) { downY = val; stillRefY = val; hasY = true; }
                                curY = val;
                                if (Math.abs(curY - stillRefY) > 28) {
                                    stillRefY = curY;
                                    stillTime = now;
                                }
                            }
                        }
                    } else if (type == EV_KEY && code == BTN_TOUCH) {
                        if (val == 1 && !inTouch) {
                            inTouch = true;
                            hasX = false;
                            hasY = false;
                            gestureHandled = false;
                            downTime = now;
                            stillTime = now;
                        } else if (val == 0 && inTouch) {
                            inTouch = false;
                            if (!gestureHandled && hasX && hasY) {
                                handleGestureLift(ctx, downX, downY, curX, curY, now - downTime);
                            }
                        }
                    } else if (type == EV_SYN && code == SYN_REPORT) {
                        if (inTouch && !gestureHandled && hasX && hasY
                                && downY >= (DS_H - 150)
                                && (downY - curY) >= 100
                                && Math.abs(curX - downX) <= 260
                                && (now - downTime) >= 320
                                && (now - stillTime) >= 220) {
                            Display ds2 = findDs2(ctx);
                            if (ds2 != null && ds2.getState() == Display.STATE_ON) {
                                gestureHandled = true;
                                Log.i(TAG, "gesture RECENTS on display=" + ds2.getDisplayId());
                                sendPillCmd(ctx, "RECENTS");
                            }
                        }
                    }
                }
            }
        } finally {
            try { fis.close(); } catch (Throwable ignored) {}
        }
    }

    private static void handleGestureLift(Context ctx, int downX, int downY, int curX, int curY, long dtMs) {
        if (dtMs > 750) return;
        Display ds2 = findDs2(ctx);
        if (ds2 == null || ds2.getState() != Display.STATE_ON) return;
        int ds2Id = ds2.getDisplayId();
        int dx = curX - downX;
        int dy = curY - downY;

        // Bottom edge swipe up -> Secondary Home
        if (downY >= (DS_H - 150) && -dy >= 95 && Math.abs(dx) <= 260) {
            if (dtMs >= 320) {
                Log.i(TAG, "gesture RECENTS(lift) on display=" + ds2Id);
                sendPillCmd(ctx, "RECENTS");
            } else {
                Log.i(TAG, "gesture HOME on display=" + ds2Id);
                sendPillCmd(ctx, "HOME");
            }
            return;
        }
        // Left edge swipe right -> Back
        if (downX <= 70 && dx >= 80 && Math.abs(dy) <= 200) {
            Log.i(TAG, "gesture BACK(L) on display=" + ds2Id);
            sendPillCmd(ctx, "HIDE_RECENTS");
            sendBack(ctx, ds2Id);
            return;
        }
        // Right edge swipe left -> Back
        if (downX >= (DS_W - 70) && -dx >= 80 && Math.abs(dy) <= 200) {
            Log.i(TAG, "gesture BACK(R) on display=" + ds2Id);
            sendPillCmd(ctx, "HIDE_RECENTS");
            sendBack(ctx, ds2Id);
        }
    }

    private static void sendPillCmd(Context ctx, String cmd) {
        LocalSocket sock = new LocalSocket();
        try {
            sock.connect(new LocalSocketAddress(PILL_SOCKET));
            OutputStream os = sock.getOutputStream();
            os.write((cmd + "\n").getBytes());
            os.flush();
            return;
        } catch (Throwable t) {
            Log.w(TAG, "LocalSocket fallback broadcast for " + cmd + ": " + t.getMessage());
        } finally {
            try { sock.close(); } catch (Throwable ignored) {}
        }
        try {
            Intent intent = new Intent(ACTION_CMD);
            intent.setPackage("com.lgvelvet.ds2pill");
            intent.putExtra("cmd", cmd);
            ctx.sendBroadcast(intent);
        } catch (Throwable t) {
            Log.e(TAG, "sendPillCmd broadcast failed for " + cmd, t);
        }
    }

    private static void sendBack(Context ctx, final int displayId) {
        try {
            long now = SystemClock.uptimeMillis();
            Object im = null;
            Class<?> imCls = null;
            try {
                imCls = Class.forName("android.hardware.input.InputManagerGlobal");
                im = imCls.getMethod("getInstance").invoke(null);
            } catch (Throwable ignored) {}
            if (im == null && ctx != null) {
                im = ctx.getSystemService("input");
                if (im != null) imCls = im.getClass();
            }
            if (im == null) {
                imCls = Class.forName("android.hardware.input.InputManager");
                im = imCls.getMethod("getInstance").invoke(null);
            }
            Method setDisp = KeyEvent.class.getMethod("setDisplayId", int.class);
            KeyEvent down = new KeyEvent(now, now, KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_BACK,
                    0, 0, -1, 0, 0, InputDevice.SOURCE_KEYBOARD);
            setDisp.invoke(down, displayId);
            KeyEvent up = new KeyEvent(now, now, KeyEvent.ACTION_UP, KeyEvent.KEYCODE_BACK,
                    0, 0, -1, 0, 0, InputDevice.SOURCE_KEYBOARD);
            setDisp.invoke(up, displayId);
            Method inject = imCls.getMethod("injectInputEvent", android.view.InputEvent.class, int.class);
            inject.invoke(im, down, 0);
            inject.invoke(im, up, 0);
        } catch (Throwable t) {
            Log.w(TAG, "injectInputEvent failed, using input fallback", t);
            try {
                Runtime.getRuntime().exec(new String[]{"input", "-d", String.valueOf(displayId), "keyevent", "4"});
            } catch (Throwable ignored) {}
        }
    }

    public static void sleepMainOnHingeClose(Context ctx) {
        if (ctx == null) return;
        try {
            PowerManager pm = ctx.getSystemService(PowerManager.class);
            if (pm == null || !pm.isInteractive()) return;
            if (!isProximityNear(ctx)) {
                Log.i(TAG, "hinge folded back (proximity far): keeping main display ON");
                return;
            }
            Class<?> sm = Class.forName("android.os.ServiceManager");
            IBinder b = (IBinder) sm.getMethod("getService", String.class).invoke(null, "power");
            Class<?> stub = Class.forName("android.os.IPowerManager$Stub");
            Object ipm = stub.getMethod("asInterface", IBinder.class).invoke(null, b);
            long now = SystemClock.uptimeMillis();
            try {
                Method m = ipm.getClass().getMethod("goToSleepWithDisplayId", int.class, long.class, int.class, int.class);
                m.invoke(ipm, 0, now, 13, 0);
            } catch (NoSuchMethodException ignored) {
                Method m = ipm.getClass().getMethod("goToSleep", long.class, int.class, int.class);
                m.invoke(ipm, now, 13, 0);
            }
            Log.i(TAG, "hinge closed (proximity near): sleeping main display (displayId=0)");
        } catch (Throwable t) {
            Log.w(TAG, "sleepMainOnHingeClose failed: " + t.getMessage());
        }
    }

    private static boolean isProximityNear(Context ctx) {
        try {
            final SensorManager sm = ctx.getSystemService(SensorManager.class);
            if (sm == null) return true;
            final Sensor prox = sm.getDefaultSensor(Sensor.TYPE_PROXIMITY);
            if (prox == null) return true;
            final float maxRange = prox.getMaximumRange();
            final boolean[] got = new boolean[] { false };
            final boolean[] near = new boolean[] { false };
            final Object lock = new Object();
            SensorEventListener listener = new SensorEventListener() {
                @Override
                public void onSensorChanged(SensorEvent event) {
                    if (event != null && event.values != null && event.values.length > 0) {
                        synchronized (lock) {
                            near[0] = event.values[0] < maxRange;
                            got[0] = true;
                            lock.notifyAll();
                        }
                    }
                }
                @Override public void onAccuracyChanged(Sensor sensor, int accuracy) {}
            };
            sm.registerListener(listener, prox, SensorManager.SENSOR_DELAY_FASTEST);
            try {
                synchronized (lock) {
                    if (!got[0]) lock.wait(160);
                }
            } finally {
                sm.unregisterListener(listener);
            }
            return got[0] && near[0];
        } catch (Throwable t) {
            return true;
        }
    }

    private static void keepMainDisplayAwake(Context ctx, long now) {
        try {
            PowerManager pm = ctx.getSystemService(PowerManager.class);
            if (pm == null || !pm.isInteractive()) return;
            Class<?> sm = Class.forName("android.os.ServiceManager");
            IBinder b = (IBinder) sm.getMethod("getService", String.class).invoke(null, "power");
            Class<?> stub = Class.forName("android.os.IPowerManager$Stub");
            Object ipm = stub.getMethod("asInterface", IBinder.class).invoke(null, b);
            Method ua = ipm.getClass().getMethod("userActivity", int.class, long.class, int.class, int.class);
            ua.invoke(ipm, 0, now, 2, 0);
        } catch (Throwable t) {
            Log.w(TAG, "keepMainDisplayAwake failed: " + t.getMessage());
        }
    }

    private static Display findDs2(Context ctx) {
        try {
            DisplayManager dm = ctx.getSystemService(DisplayManager.class);
            if (dm == null) return null;
            Method getUniqueId = Display.class.getMethod("getUniqueId");
            String cat = (String) DisplayManager.class.getField("DISPLAY_CATEGORY_ALL_INCLUDING_DISABLED").get(null);
            Display[] all = (Display[]) DisplayManager.class.getMethod("getDisplays", String.class).invoke(dm, cat);
            if (all == null) return null;
            for (Display d : all) {
                if (DS2_UNIQUE_ID.equals(getUniqueId.invoke(d))) return d;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static String findTouchEventPath() {
        BufferedReader br = null;
        try {
            br = new BufferedReader(new FileReader("/proc/bus/input/devices"));
            String line;
            boolean isLgeDs = false;
            String eventName = null;
            boolean isDirect = false;
            while ((line = br.readLine()) != null) {
                if (line.isEmpty()) {
                    if (isLgeDs && isDirect && eventName != null) {
                        File f = new File("/dev/input/" + eventName);
                        if (f.exists()) return f.getAbsolutePath();
                    }
                    isLgeDs = false;
                    eventName = null;
                    isDirect = false;
                    continue;
                }
                if (line.startsWith("N: Name=\"LGE LMG905N\"")) {
                    isLgeDs = true;
                } else if (line.startsWith("H: Handlers=")) {
                    for (String tok : line.substring(12).trim().split("\\s+")) {
                        if (tok.startsWith("event")) {
                            eventName = tok;
                            break;
                        }
                    }
                } else if (line.startsWith("B: PROP=") && line.contains("PROP=2")) {
                    isDirect = true;
                }
            }
            if (isLgeDs && isDirect && eventName != null) {
                File f = new File("/dev/input/" + eventName);
                if (f.exists()) return f.getAbsolutePath();
            }
        } catch (Throwable ignored) {
        } finally {
            try { if (br != null) br.close(); } catch (Throwable ignored) {}
        }
        return null;
    }
}
