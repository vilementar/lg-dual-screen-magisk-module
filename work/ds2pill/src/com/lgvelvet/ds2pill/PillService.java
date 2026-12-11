package com.lgvelvet.ds2pill;

import android.accessibilityservice.AccessibilityService;
import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.usage.UsageStats;
import android.app.usage.UsageStatsManager;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.hardware.display.DisplayManager;
import android.net.LocalServerSocket;
import android.net.LocalSocket;
import android.net.LocalSocketAddress;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.Display;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class PillService extends AccessibilityService {
    private static final String TAG = "DS2PillService";
    private static final String DS2_UNIQUE_ID = "local:4";
    private static final String ACTION_CMD = "com.lgvelvet.ds2pill.CMD";
    private static final String SOCKET_NAME = "ds2pill_cmd";
    private static final String BRIDGE_SOCKET = "ds2bridge_cmd";
    private static final String PREFS_NAME = "ds2_prefs";
    private static final String KEY_LAUNCHER_PKG = "ds2_launcher_pkg";
    private static final String KEY_LAUNCHER_CLS = "ds2_launcher_cls";
    private static final String NOTIF_CHANNEL_ID = "ds2_control";
    private static final int NOTIF_ID = 2001;

    private Handler mMainHandler;
    private DisplayManager mDm;
    private View mPillView;
    private WindowManager mPillWm;
    private int mPillDisplayId = -1;
    private int mAutoLaunchedDisplayId = -1;

    private View mRecentsView;
    private WindowManager mRecentsWm;
    private Boolean mLastNotifOn = null;

    private LocalServerSocket mServerSocket;
    private volatile boolean mRunning = false;

    private final DisplayManager.DisplayListener mDisplayListener = new DisplayManager.DisplayListener() {
        @Override public void onDisplayAdded(int displayId) { refreshPill(); }
        @Override public void onDisplayRemoved(int displayId) { refreshPill(); }
        @Override public void onDisplayChanged(int displayId) { refreshPill(); }
    };

    private final BroadcastReceiver mCmdReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            if (intent != null && ACTION_CMD.equals(intent.getAction())) {
                String cmd = intent.getStringExtra("cmd");
                if (cmd != null) handleCommand(cmd);
            }
        }
    };

    @Override
    protected void onServiceConnected() {
        super.onServiceConnected();
        mMainHandler = new Handler(Looper.getMainLooper());
        mDm = getSystemService(DisplayManager.class);
        if (mDm != null) {
            mDm.registerDisplayListener(mDisplayListener, mMainHandler);
        }
        IntentFilter filter = new IntentFilter(ACTION_CMD);
        if (Build.VERSION.SDK_INT >= 33) {
            registerReceiver(mCmdReceiver, filter, Context.RECEIVER_EXPORTED);
        } else {
            registerReceiver(mCmdReceiver, filter);
        }
        startSocketServer();
        refreshPill();
        Log.i(TAG, "connected");
    }

    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        // Not needed; gestures are read from kernel input by DualScreenBridgeDaemon.
    }

    @Override
    public void onInterrupt() {
    }

    @Override
    public void onDestroy() {
        mRunning = false;
        if (mServerSocket != null) {
            try { mServerSocket.close(); } catch (Throwable ignored) {}
            mServerSocket = null;
        }
        try { unregisterReceiver(mCmdReceiver); } catch (Throwable ignored) {}
        if (mDm != null) {
            try { mDm.unregisterDisplayListener(mDisplayListener); } catch (Throwable ignored) {}
        }
        removePill();
        hideRecentsOverlay();
        cancelControlNotification();
        super.onDestroy();
    }

    private void startSocketServer() {
        mRunning = true;
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    mServerSocket = new LocalServerSocket(SOCKET_NAME);
                    Log.i(TAG, "LocalServerSocket listening: " + SOCKET_NAME);
                    while (mRunning) {
                        LocalSocket client = mServerSocket.accept();
                        try {
                            BufferedReader br = new BufferedReader(new InputStreamReader(client.getInputStream()));
                            String line = br.readLine();
                            if (line != null) {
                                final String cmd = line.trim();
                                mMainHandler.post(new Runnable() {
                                    @Override public void run() { handleCommand(cmd); }
                                });
                            }
                        } catch (Throwable ignored) {
                        } finally {
                            try { client.close(); } catch (Throwable ignored) {}
                        }
                    }
                } catch (Throwable t) {
                    if (mRunning) Log.w(TAG, "socket server stopped", t);
                }
            }
        }, "DS2PillSocket");
        t.setDaemon(true);
        t.start();
    }

    private Display findDs2() {
        try {
            if (mDm == null) mDm = getSystemService(DisplayManager.class);
            if (mDm == null) return null;
            Display[] list = null;
            try {
                String cat = (String) DisplayManager.class.getField("DISPLAY_CATEGORY_ALL_INCLUDING_DISABLED").get(null);
                list = (Display[]) DisplayManager.class.getMethod("getDisplays", String.class).invoke(mDm, cat);
            } catch (Throwable ignored) {}
            if (list == null) list = mDm.getDisplays();
            if (list == null) return null;

            Method getUniqueId = null;
            try { getUniqueId = Display.class.getMethod("getUniqueId"); } catch (Throwable ignored) {}

            for (Display d : list) {
                if (d.getDisplayId() == Display.DEFAULT_DISPLAY) continue;
                if (getUniqueId != null) {
                    try {
                        if (DS2_UNIQUE_ID.equals(getUniqueId.invoke(d))) return d;
                    } catch (Throwable ignored) {}
                }
                String desc = String.valueOf(d);
                if (desc.contains("local:4") || desc.contains("INTERNAL")) return d;
            }
            for (Display d : list) {
                if (d.getDisplayId() == Display.DEFAULT_DISPLAY) continue;
                DisplayMetrics dm = new DisplayMetrics();
                d.getRealMetrics(dm);
                int w = Math.min(dm.widthPixels, dm.heightPixels);
                int h = Math.max(dm.widthPixels, dm.heightPixels);
                if (w == 1080 && h == 2460) return d;
            }
        } catch (Throwable t) {
            Log.w(TAG, "findDs2 failed", t);
        }
        return null;
    }

    private Context createWindowCtx(Display ds2) {
        Context dCtx = createDisplayContext(ds2);
        try {
            return dCtx.createWindowContext(WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY, null);
        } catch (Throwable t) {
            return dCtx;
        }
    }

    private static int dp(DisplayMetrics dm, float dpVal) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, dpVal, dm));
    }

    private void refreshPill() {
        if (mMainHandler == null) return;
        mMainHandler.post(new Runnable() {
            @Override
            public void run() {
                Display ds2 = findDs2();
                updateControlNotification(ds2);
                if (ds2 == null) {
                    mAutoLaunchedDisplayId = -1;
                    removePill();
                    hideRecentsOverlay();
                    return;
                }
                if (ds2.getState() != Display.STATE_ON) {
                    removePill();
                    hideRecentsOverlay();
                    return;
                }
                int targetId = ds2.getDisplayId();
                if (mAutoLaunchedDisplayId != targetId) {
                    mAutoLaunchedDisplayId = targetId;
                    launchSecondaryHome(targetId);
                }
                if (mPillView != null && mPillDisplayId == targetId) return;
                removePill();
                try {
                    Context wCtx = createWindowCtx(ds2);
                    WindowManager wm = wCtx.getSystemService(WindowManager.class);
                    if (wm == null) return;

                    DisplayMetrics dm = new DisplayMetrics();
                    ds2.getRealMetrics(dm);

                    View pill = new View(wCtx);
                    GradientDrawable bg = new GradientDrawable();
                    bg.setColor(Color.argb(215, 255, 255, 255));
                    bg.setStroke(Math.max(1, dp(dm, 0.75f)), Color.argb(85, 0, 0, 0));
                    bg.setCornerRadius(dp(dm, 8f));
                    pill.setBackground(bg);

                    WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                            dp(dm, 118f),
                            dp(dm, 4.5f),
                            WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                            WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                                    | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                                    | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                                    | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                            PixelFormat.TRANSLUCENT);
                    lp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
                    lp.y = dp(dm, 8f);
                    lp.setTitle("DS2GesturePill");
                    wm.addView(pill, lp);
                    mPillView = pill;
                    mPillWm = wm;
                    mPillDisplayId = targetId;
                    Log.i(TAG, "gesture pill shown on display=" + targetId);
                } catch (Throwable t) {
                    Log.e(TAG, "refreshPill failed", t);
                }
            }
        });
    }

    private void removePill() {
        if (mPillView != null && mPillWm != null) {
            try { mPillWm.removeViewImmediate(mPillView); } catch (Throwable ignored) {}
        }
        mPillView = null;
        mPillWm = null;
        mPillDisplayId = -1;
    }

    private void updateControlNotification(Display ds2) {
        try {
            NotificationManager nm = getSystemService(NotificationManager.class);
            if (nm == null) return;
            if (ds2 == null) {
                cancelControlNotification();
                return;
            }
            boolean isOn = (ds2.getState() == Display.STATE_ON);
            if (mLastNotifOn != null && mLastNotifOn.booleanValue() == isOn) return;
            mLastNotifOn = isOn;

            NotificationChannel ch = new NotificationChannel(
                    NOTIF_CHANNEL_ID, getString(R.string.notif_channel_name), NotificationManager.IMPORTANCE_LOW);
            ch.setShowBadge(false);
            nm.createNotificationChannel(ch);

            Intent toggleIntent = new Intent(ACTION_CMD).setPackage(getPackageName());
            toggleIntent.putExtra("cmd", isOn ? "DS2_OFF" : "DS2_ON");
            PendingIntent togglePi = PendingIntent.getBroadcast(
                    this, 101, toggleIntent,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

            Intent pickerIntent = new Intent(ACTION_CMD).setPackage(getPackageName());
            pickerIntent.putExtra("cmd", "PICKER_WAKE");
            PendingIntent pickerPi = PendingIntent.getBroadcast(
                    this, 102, pickerIntent,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

            Notification.Builder nb = new Notification.Builder(this, NOTIF_CHANNEL_ID)
                    .setSmallIcon(android.R.drawable.ic_menu_view)
                    .setContentTitle(getString(R.string.notif_title))
                    .setContentText(getString(isOn ? R.string.notif_status_on : R.string.notif_status_off))
                    .setOngoing(true)
                    .setOnlyAlertOnce(true)
                    .addAction(new Notification.Action.Builder(
                            null, getString(isOn ? R.string.notif_turn_off : R.string.notif_turn_on), togglePi).build())
                    .addAction(new Notification.Action.Builder(
                            null, getString(R.string.notif_choose_launcher), pickerPi).build());

            nm.notify(NOTIF_ID, nb.build());
        } catch (Throwable t) {
            Log.w(TAG, "updateControlNotification failed", t);
        }
    }

    private void cancelControlNotification() {
        mLastNotifOn = null;
        try {
            NotificationManager nm = getSystemService(NotificationManager.class);
            if (nm != null) nm.cancel(NOTIF_ID);
        } catch (Throwable ignored) {}
    }

    private void sendBridgeCmd(final String cmd) {
        new Thread(new Runnable() {
            @Override
            public void run() {
                LocalSocket s = new LocalSocket();
                try {
                    s.connect(new LocalSocketAddress(BRIDGE_SOCKET));
                    OutputStream os = s.getOutputStream();
                    os.write((cmd + "\n").getBytes());
                    os.flush();
                } catch (Throwable t) {
                    Log.w(TAG, "sendBridgeCmd failed: " + cmd, t);
                } finally {
                    try { s.close(); } catch (Throwable ignored) {}
                }
            }
        }, "DS2BridgeClient").start();
    }

    private void handleCommand(String cmd) {
        if ("DS2_OFF".equals(cmd)) {
            sendBridgeCmd("DS2_OFF");
            return;
        }
        if ("DS2_ON".equals(cmd)) {
            sendBridgeCmd("DS2_ON");
            return;
        }
        if ("PICKER_WAKE".equals(cmd)) {
            Display d = findDs2();
            if (d != null && d.getState() != Display.STATE_ON) {
                sendBridgeCmd("DS2_ON");
                mMainHandler.postDelayed(new Runnable() {
                    @Override public void run() {
                        Display cur = findDs2();
                        if (cur != null && cur.getState() == Display.STATE_ON) {
                            showLauncherPickerOverlay(cur);
                        }
                    }
                }, 600);
            } else if (d != null) {
                showLauncherPickerOverlay(d);
            }
            return;
        }
        Display ds2 = findDs2();
        if (ds2 == null || ds2.getState() != Display.STATE_ON) {
            hideRecentsOverlay();
            return;
        }
        if ("HOME".equals(cmd)) {
            hideRecentsOverlay();
            launchSecondaryHome(ds2.getDisplayId());
        } else if ("RECENTS".equals(cmd)) {
            if (mRecentsView != null) {
                hideRecentsOverlay();
            } else {
                showRecentsOverlay(ds2);
            }
        } else if ("PICKER".equals(cmd)) {
            showLauncherPickerOverlay(ds2);
        } else if ("HIDE_RECENTS".equals(cmd)) {
            hideRecentsOverlay();
        }
    }

    private void launchSecondaryHome(int ds2Id) {
        try {
            Intent intent = new Intent(Intent.ACTION_MAIN);
            intent.addCategory(Intent.CATEGORY_SECONDARY_HOME);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK
                    | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED
                    | Intent.FLAG_ACTIVITY_SINGLE_TOP);

            PackageManager pm = getPackageManager();
            SharedPreferences sp = getSharedPreferences(PREFS_NAME, MODE_PRIVATE);
            String savedPkg = sp.getString(KEY_LAUNCHER_PKG, null);
            String savedCls = sp.getString(KEY_LAUNCHER_CLS, null);

            ComponentName target = null;
            if (savedPkg != null && savedCls != null && !"com.android.launcher3".equals(savedPkg)) {
                ComponentName cand = new ComponentName(savedPkg, savedCls);
                Intent test = new Intent(Intent.ACTION_MAIN).setComponent(cand);
                if (pm.resolveActivity(test, 0) != null) {
                    target = cand;
                }
            }
            if (target == null) {
                ComponentName lgHome = new ComponentName(
                        "com.lge.secondlauncher",
                        "com.lge.secondlauncher.AllAppsLauncherExtension");
                if (pm.resolveActivity(new Intent(intent).setComponent(lgHome), 0) != null) {
                    target = lgHome;
                }
            }
            if (target != null) {
                intent.setComponent(target);
                if (!"com.lge.secondlauncher".equals(target.getPackageName())) {
                    intent.removeCategory(Intent.CATEGORY_SECONDARY_HOME);
                    intent.addCategory(Intent.CATEGORY_HOME);
                }
            }
            ActivityOptions opts = ActivityOptions.makeBasic();
            opts.setLaunchDisplayId(ds2Id);
            startActivity(intent, opts.toBundle());
            Log.i(TAG, "launched SecondaryHome (" + target + ") on display=" + ds2Id);
        } catch (Throwable t) {
            Log.e(TAG, "launchSecondaryHome failed", t);
        }
    }

    @SuppressWarnings("deprecation")
    private void showRecentsOverlay(final Display ds2) {
        hideRecentsOverlay();
        try {
            final int ds2Id = ds2.getDisplayId();
            Context wCtx = createWindowCtx(ds2);
            WindowManager wm = wCtx.getSystemService(WindowManager.class);
            if (wm == null) return;

            DisplayMetrics dm = new DisplayMetrics();
            ds2.getRealMetrics(dm);

            FrameLayout scrim = new FrameLayout(wCtx);
            scrim.setBackgroundColor(Color.argb(145, 0, 0, 0));
            scrim.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { hideRecentsOverlay(); }
            });

            LinearLayout sheet = new LinearLayout(wCtx);
            sheet.setOrientation(LinearLayout.VERTICAL);
            sheet.setPadding(dp(dm, 14), dp(dm, 14), dp(dm, 14), dp(dm, 16));
            GradientDrawable sheetBg = new GradientDrawable();
            sheetBg.setColor(Color.argb(240, 30, 32, 36));
            sheetBg.setCornerRadius(dp(dm, 22));
            sheetBg.setStroke(dp(dm, 1), Color.argb(50, 255, 255, 255));
            sheet.setBackground(sheetBg);
            sheet.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { /* consume */ }
            });

            LinearLayout header = new LinearLayout(wCtx);
            header.setOrientation(LinearLayout.HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            TextView title = new TextView(wCtx);
            title.setText(getString(R.string.recents_title));
            title.setTextColor(Color.WHITE);
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
            header.addView(title, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));

            TextView pickerBtn = makeChip(wCtx, dm, getString(R.string.recents_launcher_chip), Color.argb(45, 255, 255, 255));
            pickerBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showLauncherPickerOverlay(ds2);
                }
            });
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            plp.rightMargin = dp(dm, 8);
            header.addView(pickerBtn, plp);

            TextView homeBtn = makeChip(wCtx, dm, getString(R.string.recents_home_chip), Color.argb(60, 255, 255, 255));
            homeBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hideRecentsOverlay();
                    launchSecondaryHome(ds2Id);
                }
            });
            header.addView(homeBtn);
            sheet.addView(header, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT));

            HorizontalScrollView hsv = new HorizontalScrollView(wCtx);
            hsv.setHorizontalScrollBarEnabled(false);
            LinearLayout row = new LinearLayout(wCtx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setPadding(0, dp(dm, 12), 0, dp(dm, 4));

            ActivityManager am = getSystemService(ActivityManager.class);
            PackageManager pm = getPackageManager();
            Set<String> seen = new HashSet<String>();
            seen.add(getPackageName());
            seen.add("com.lge.secondlauncher");
            seen.add("com.android.launcher3");
            seen.add("com.android.systemui");

            List<String> recentsPkgs = new ArrayList<String>();
            if (am != null) {
                try {
                    List<ActivityManager.RecentTaskInfo> tasks = am.getRecentTasks(
                            20, ActivityManager.RECENT_IGNORE_UNAVAILABLE);
                    if (tasks != null) {
                        for (ActivityManager.RecentTaskInfo rti : tasks) {
                            if (rti.baseIntent == null || rti.baseIntent.getComponent() == null) continue;
                            String pkg = rti.baseIntent.getComponent().getPackageName();
                            if (pkg != null && !seen.contains(pkg) && pm.getLaunchIntentForPackage(pkg) != null) {
                                seen.add(pkg);
                                recentsPkgs.add(pkg);
                            }
                        }
                    }
                } catch (Throwable ignored) {}
            }

            if (recentsPkgs.isEmpty()) {
                try {
                    UsageStatsManager usm = getSystemService(UsageStatsManager.class);
                    if (usm != null) {
                        long now = System.currentTimeMillis();
                        List<UsageStats> stats = usm.queryUsageStats(
                                UsageStatsManager.INTERVAL_DAILY, now - 12L * 3600L * 1000L, now);
                        if (stats != null) {
                            Collections.sort(stats, new Comparator<UsageStats>() {
                                @Override
                                public int compare(UsageStats a, UsageStats b) {
                                    return Long.compare(b.getLastTimeUsed(), a.getLastTimeUsed());
                                }
                            });
                            for (UsageStats us : stats) {
                                String pkg = us.getPackageName();
                                if (pkg != null && !seen.contains(pkg) && us.getLastTimeUsed() > 0
                                        && pm.getLaunchIntentForPackage(pkg) != null) {
                                    seen.add(pkg);
                                    recentsPkgs.add(pkg);
                                    if (recentsPkgs.size() >= 12) break;
                                }
                            }
                        }
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "UsageStats fallback failed", t);
                }
            }

            for (final String pkg : recentsPkgs) {
                final Intent launchIntent = pm.getLaunchIntentForPackage(pkg);
                if (launchIntent == null) continue;

                LinearLayout card = new LinearLayout(wCtx);
                card.setOrientation(LinearLayout.VERTICAL);
                card.setGravity(Gravity.CENTER_HORIZONTAL);
                card.setPadding(dp(dm, 10), dp(dm, 10), dp(dm, 10), dp(dm, 8));
                GradientDrawable cardBg = new GradientDrawable();
                cardBg.setColor(Color.argb(26, 255, 255, 255));
                cardBg.setCornerRadius(dp(dm, 16));
                card.setBackground(cardBg);

                ImageView iv = new ImageView(wCtx);
                try {
                    Drawable icon = pm.getApplicationIcon(pkg);
                    iv.setImageDrawable(icon);
                } catch (Throwable ignored) {}
                card.addView(iv, new LinearLayout.LayoutParams(dp(dm, 52), dp(dm, 52)));

                TextView tv = new TextView(wCtx);
                tv.setTextColor(Color.argb(235, 255, 255, 255));
                tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11);
                tv.setSingleLine(true);
                tv.setEllipsize(TextUtils.TruncateAt.END);
                tv.setGravity(Gravity.CENTER);
                tv.setPadding(0, dp(dm, 6), 0, 0);
                try {
                    ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
                    tv.setText(pm.getApplicationLabel(ai));
                } catch (Throwable t) {
                    tv.setText(pkg);
                }
                card.addView(tv, new LinearLayout.LayoutParams(dp(dm, 78), LinearLayout.LayoutParams.WRAP_CONTENT));

                card.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        hideRecentsOverlay();
                        try {
                            launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                            ActivityOptions opts = ActivityOptions.makeBasic();
                            opts.setLaunchDisplayId(ds2Id);
                            startActivity(launchIntent, opts.toBundle());
                        } catch (Throwable t) {
                            Log.e(TAG, "launch recent failed: " + pkg, t);
                        }
                    }
                });

                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.WRAP_CONTENT,
                        LinearLayout.LayoutParams.WRAP_CONTENT);
                clp.rightMargin = dp(dm, 10);
                row.addView(card, clp);
                if (row.getChildCount() >= 12) break;
            }

            if (row.getChildCount() == 0) {
                TextView empty = new TextView(wCtx);
                empty.setText(getString(R.string.recents_empty));
                empty.setTextColor(Color.argb(180, 255, 255, 255));
                empty.setPadding(dp(dm, 8), dp(dm, 12), dp(dm, 8), dp(dm, 12));
                row.addView(empty);
            }

            hsv.addView(row);
            LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            hlp.topMargin = dp(dm, 4);
            sheet.addView(hsv, hlp);

            FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT,
                    FrameLayout.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM);
            slp.leftMargin = dp(dm, 12);
            slp.rightMargin = dp(dm, 12);
            slp.bottomMargin = dp(dm, 32);
            scrim.addView(sheet, slp);

            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                            | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                    PixelFormat.TRANSLUCENT);
            lp.setTitle("DS2RecentsOverlay");
            wm.addView(scrim, lp);
            mRecentsView = scrim;
            mRecentsWm = wm;
        } catch (Throwable t) {
            Log.e(TAG, "showRecentsOverlay failed", t);
        }
    }

    private static TextView makeChip(Context ctx, DisplayMetrics dm, String label, int bgColor) {
        TextView tv = new TextView(ctx);
        tv.setText(label);
        tv.setTextColor(Color.WHITE);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12);
        tv.setPadding(dp(dm, 12), dp(dm, 6), dp(dm, 12), dp(dm, 6));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(bgColor);
        bg.setCornerRadius(dp(dm, 14));
        tv.setBackground(bg);
        return tv;
    }

    private void showLauncherPickerOverlay(final Display ds2) {
        hideRecentsOverlay();
        try {
            final int ds2Id = ds2.getDisplayId();
            Context wCtx = createWindowCtx(ds2);
            WindowManager wm = wCtx.getSystemService(WindowManager.class);
            if (wm == null) return;

            DisplayMetrics dm = new DisplayMetrics();
            ds2.getRealMetrics(dm);

            FrameLayout scrim = new FrameLayout(wCtx);
            scrim.setBackgroundColor(Color.argb(165, 0, 0, 0));
            scrim.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { hideRecentsOverlay(); }
            });

            LinearLayout sheet = new LinearLayout(wCtx);
            sheet.setOrientation(LinearLayout.VERTICAL);
            sheet.setPadding(dp(dm, 16), dp(dm, 16), dp(dm, 16), dp(dm, 16));
            GradientDrawable sheetBg = new GradientDrawable();
            sheetBg.setColor(Color.argb(245, 30, 32, 36));
            sheetBg.setCornerRadius(dp(dm, 22));
            sheetBg.setStroke(dp(dm, 1), Color.argb(50, 255, 255, 255));
            sheet.setBackground(sheetBg);
            sheet.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {}
            });

            TextView title = new TextView(wCtx);
            title.setText(getString(R.string.picker_title));
            title.setTextColor(Color.WHITE);
            title.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            title.setPadding(0, 0, 0, dp(dm, 10));
            sheet.addView(title);

            PackageManager pm = getPackageManager();
            Map<String, ResolveInfo> launchers = new LinkedHashMap<String, ResolveInfo>();
            String[] cats = new String[] { Intent.CATEGORY_SECONDARY_HOME, Intent.CATEGORY_HOME };
            for (String cat : cats) {
                Intent q = new Intent(Intent.ACTION_MAIN).addCategory(cat);
                List<ResolveInfo> ris = pm.queryIntentActivities(q, PackageManager.MATCH_ALL);
                if (ris != null) {
                    for (ResolveInfo ri : ris) {
                        if (ri.activityInfo == null) continue;
                        ActivityInfo ai = ri.activityInfo;
                        if ("com.android.internal.app.ResolverActivity".equals(ai.name)) continue;
                        if ("com.android.settings".equals(ai.packageName)) continue;
                        if ("com.android.launcher3".equals(ai.packageName)) continue;
                        String key = ai.packageName + "/" + ai.name;
                        if (!launchers.containsKey(key)) launchers.put(key, ri);
                    }
                }
            }

            SharedPreferences sp = getSharedPreferences(PREFS_NAME, MODE_PRIVATE);
            String curPkg = sp.getString(KEY_LAUNCHER_PKG, "com.lge.secondlauncher");
            String curCls = sp.getString(KEY_LAUNCHER_CLS, "com.lge.secondlauncher.AllAppsLauncherExtension");

            for (final ResolveInfo ri : launchers.values()) {
                final String pkg = ri.activityInfo.packageName;
                final String cls = ri.activityInfo.name;
                boolean selected = pkg.equals(curPkg) && cls.equals(curCls);

                LinearLayout row = new LinearLayout(wCtx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(dp(dm, 12), dp(dm, 10), dp(dm, 12), dp(dm, 10));
                GradientDrawable rbg = new GradientDrawable();
                rbg.setColor(selected ? Color.argb(65, 110, 180, 255) : Color.argb(24, 255, 255, 255));
                rbg.setCornerRadius(dp(dm, 14));
                row.setBackground(rbg);

                ImageView iv = new ImageView(wCtx);
                try { iv.setImageDrawable(ri.loadIcon(pm)); } catch (Throwable ignored) {}
                row.addView(iv, new LinearLayout.LayoutParams(dp(dm, 36), dp(dm, 36)));

                TextView tv = new TextView(wCtx);
                tv.setText(ri.loadLabel(pm) + (selected ? "  \u2713" : ""));
                tv.setTextColor(Color.WHITE);
                tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
                tv.setPadding(dp(dm, 12), 0, 0, 0);
                row.addView(tv, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));

                row.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        getSharedPreferences(PREFS_NAME, MODE_PRIVATE)
                                .edit()
                                .putString(KEY_LAUNCHER_PKG, pkg)
                                .putString(KEY_LAUNCHER_CLS, cls)
                                .apply();
                        hideRecentsOverlay();
                        launchSecondaryHome(ds2Id);
                    }
                });

                LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT,
                        LinearLayout.LayoutParams.WRAP_CONTENT);
                rlp.bottomMargin = dp(dm, 8);
                sheet.addView(row, rlp);
            }

            FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT,
                    FrameLayout.LayoutParams.WRAP_CONTENT,
                    Gravity.BOTTOM);
            slp.leftMargin = dp(dm, 12);
            slp.rightMargin = dp(dm, 12);
            slp.bottomMargin = dp(dm, 32);
            scrim.addView(sheet, slp);

            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.MATCH_PARENT,
                    WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                    WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                            | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS,
                    PixelFormat.TRANSLUCENT);
            lp.setTitle("DS2RecentsOverlay");
            wm.addView(scrim, lp);
            mRecentsView = scrim;
            mRecentsWm = wm;
        } catch (Throwable t) {
            Log.e(TAG, "showLauncherPickerOverlay failed", t);
        }
    }

    private void hideRecentsOverlay() {
        if (mRecentsView != null && mRecentsWm != null) {
            try { mRecentsWm.removeViewImmediate(mRecentsView); } catch (Throwable ignored) {}
        }
        mRecentsView = null;
        mRecentsWm = null;
    }
}
