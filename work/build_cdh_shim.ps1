$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu'
$tools = "$root\tools"
$work = "$root\work"
$javac = "$tools\jdk17\bin\javac.exe"
$keytool = "$tools\jdk17\bin\keytool.exe"
$d8 = "$tools\build-tools\d8.bat"
$zipalign = "$tools\build-tools\zipalign.exe"
$apksigner = "$tools\build-tools\apksigner.bat"
$androidJar = "$tools\android-34.jar"
$java = "$tools\jdk17\bin\java.exe"

$shimSrc = "$work\lge_shim\src"
$shimCls = "$work\lge_shim\cls"
$shimDex = "$work\lge_shim\dex"
Remove-Item "$work\lge_shim" -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $shimSrc,$shimCls,$shimDex | Out-Null

function Write-Java($relPath, $code) {
  $full = Join-Path $shimSrc $relPath
  New-Item -ItemType Directory -Force -Path (Split-Path $full) | Out-Null
  [System.IO.File]::WriteAllText($full, $code, [System.Text.UTF8Encoding]::new($false))
}

# 1. com.lge.os.Build
Write-Java 'com\lge\os\Build.java' @'
package com.lge.os;
public class Build {
    public static class CA_TARGET {
        public static final String COUNTRY = "PL";
        public static final String OPERATOR = "OPEN";
    }
    public static class LGUI_VERSION {
        public static final int RELEASE = 11;
    }
    public static class VERSION {
        public static final boolean IS_OS_UPGRADED = true;
        public static final String ORIGINAL_RELEASE = "10";
    }
}
'@

# 2. com.lge.content.pm.PackageManagerEx
Write-Java 'com\lge\content\pm\PackageManagerEx.java' @'
package com.lge.content.pm;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageItemInfo;
import android.content.pm.PackageManager;
import android.graphics.drawable.Drawable;

public class PackageManagerEx {
    private static final PackageManagerEx sInstance = new PackageManagerEx();
    public static PackageManagerEx getDefault() { return sInstance; }
    public String[] getDisabledByLGLauncherPackageList(int userId) { return new String[0]; }
    public Drawable getIconDrawableAsIconFrameTheme(Context ctx, Drawable icon, String pkg, int flags) { return icon; }
    public Drawable getIconDrawableAsTheme(Context ctx, Drawable icon, String pkg) { return icon; }
    public long getLastDisabledTime(String pkg, int userId) { return 0L; }
    public boolean isResOverlayed(Context ctx, String pkg, int flags) { return false; }
    public Drawable loadUnbadgedFramedIcon(Context ctx, PackageItemInfo itemInfo, ApplicationInfo appInfo) {
        if (ctx == null) return null;
        PackageManager pm = ctx.getPackageManager();
        if (itemInfo != null) {
            try { return itemInfo.loadUnbadgedIcon(pm); } catch (Throwable ignored) {}
            try { return itemInfo.loadIcon(pm); } catch (Throwable ignored) {}
        }
        if (appInfo != null) {
            try { return pm.getApplicationIcon(appInfo); } catch (Throwable ignored) {}
        }
        return null;
    }
}
'@

# 3. com.lge.mdm.*
Write-Java 'com\lge\mdm\LGMDMManager.java' @'
package com.lge.mdm;
import android.content.ComponentName;
public class LGMDMManager {
    private static final LGMDMManager sInstance = new LGMDMManager();
    public static LGMDMManager getInstance() { return sInstance; }
    public boolean getEnforceDefaultLauncher(ComponentName cn) { return false; }
    public String getMDMVersion() { return ""; }
}
'@

Write-Java 'com\lge\mdm\LGMDMManagerInternal.java' @'
package com.lge.mdm;
import android.content.ComponentName;
import android.content.Context;
public class LGMDMManagerInternal {
    private static final LGMDMManagerInternal sInstance = new LGMDMManagerInternal();
    public static LGMDMManagerInternal getInstance() { return sInstance; }
    public boolean checkAllowMultiWindow() { return true; }
    public int checkStartActivity(Context ctx, String pkg, String cls) { return 0; }
    public int checkStartActivity(Context ctx, String pkg, String cls, boolean flag) { return 0; }
    public boolean checkUninstallAllow(ComponentName cn, String pkg, int userId) { return true; }
}
'@

# 4. com.lge.systemservice.core.*
Write-Java 'com\lge\systemservice\core\LGPowerManagerHelper.java' @'
package com.lge.systemservice.core;
public class LGPowerManagerHelper {
    public void checkDualDisplayPowerOn(boolean on) {}
}
'@

Write-Java 'com\lge\systemservice\core\halinterface\TouchHalManager.java' @'
package com.lge.systemservice.core.halinterface;
public class TouchHalManager {
    public void setAppData(int a, String b, int c, int d) {}
}
'@

Write-Java 'com\lge\systemservice\core\LGContext.java' @'
package com.lge.systemservice.core;
import android.content.Context;
import com.lge.systemservice.core.halinterface.TouchHalManager;
public class LGContext {
    public LGContext(Context ctx) {}
    public Object getLGSystemService(String name) {
        if (name != null) {
            String low = name.toLowerCase();
            if (low.contains("power")) return new LGPowerManagerHelper();
            if (low.contains("touch")) return new TouchHalManager();
        }
        return null;
    }
}
'@

# 5. com.lge.loader.power.ILGPowerManagerLoader
Write-Java 'com\lge\loader\power\ILGPowerManagerLoader.java' @'
package com.lge.loader.power;
public interface ILGPowerManagerLoader {
    int boost(int mode);
}
'@

# 6. com.lge.uicc.LGUiccManager
Write-Java 'com\lge\uicc\LGUiccManager.java' @'
package com.lge.uicc;
public class LGUiccManager {
    public static String getProperty(String key, String defVal) { return defVal; }
}
'@

# 7. com.lge.provider.LGSearchIndexablesContract
Write-Java 'com\lge\provider\LGSearchIndexablesContract.java' @'
package com.lge.provider;
public class LGSearchIndexablesContract {
    public static final String[] INDEXABLES_RAW_COLUMNS = new String[] {
        "rank", "title", "summaryOn", "summaryOff", "entries", "keywords",
        "screenTitle", "className", "iconResId", "intentAction",
        "intentTargetPackage", "intentTargetClass", "key", "user_id",
        "payload_type", "payload"
    };
    public static final String[] INDEXABLES_XML_RES_COLUMNS = new String[] {
        "rank", "xmlResId", "className", "iconResId", "intentAction",
        "intentTargetPackage", "intentTargetClass"
    };
    public static final String[] NON_INDEXABLES_KEYS_COLUMNS = new String[] { "key" };
}
'@

# 8. com.lge.app.permission.*
Write-Java 'com\lge\app\permission\GuideUiProvider.java' @'
package com.lge.app.permission;
public interface GuideUiProvider {}
'@

Write-Java 'com\lge\app\permission\DefaultUiProvider.java' @'
package com.lge.app.permission;
public class DefaultUiProvider implements GuideUiProvider {
    public DefaultUiProvider() {}
}
'@

Write-Java 'com\lge\app\permission\RequestPermissionsHelper.java' @'
package com.lge.app.permission;
import android.app.Activity;
public class RequestPermissionsHelper {
    public static boolean handlePermissionRequestResult(Activity act, String[] perms, boolean flag, GuideUiProvider ui) {
        return false;
    }
}
'@

# 9. com.lge.bnr.* & com.lge.mrg.*
Write-Java 'com\lge\bnr\model\BNRFailItem.java' @'
package com.lge.bnr.model;
public class BNRFailItem {
    public void setFailCode(int code) {}
    public void setPackageNm(String nm) {}
    public void setPackageVersion(String ver) {}
    public void setPackageVersionCode(int code) {}
}
'@

Write-Java 'com\lge\bnr\framework\IBNRFrameworkAPI.java' @'
package com.lge.bnr.framework;
import com.lge.bnr.model.BNRFailItem;
public interface IBNRFrameworkAPI {
    void setBackupComplete(String tag, BNRFailItem item);
    void setBackupProgress(String tag, int progress);
    void setRestoreComplete(String tag, BNRFailItem item);
    void setRestoreProgress(String tag, int progress);
}
'@

Write-Java 'com\lge\bnr\framework\LGBackupException.java' @'
package com.lge.bnr.framework;
public class LGBackupException extends Exception {
    public LGBackupException() {}
    public LGBackupException(String msg) { super(msg); }
}
'@

Write-Java 'com\lge\bnr\framework\LGBackupAgent.java' @'
package com.lge.bnr.framework;
import android.content.Context;
import android.content.Intent;
public class LGBackupAgent {
    public boolean isCancle = false;
    public LGBackupAgent(Context ctx, Intent intent) {}
}
'@

Write-Java 'com\lge\mrg\service\IBackupInfoReporter.java' @'
package com.lge.mrg.service;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
public interface IBackupInfoReporter extends IInterface {
    public static abstract class Stub extends Binder implements IBackupInfoReporter {
        public Stub() {}
        @Override public IBinder asBinder() { return this; }
        public static IBackupInfoReporter asInterface(IBinder obj) { return null; }
    }
}
'@

Write-Java 'com\lge\mrg\service\IActionManagerService.java' @'
package com.lge.mrg.service;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
public interface IActionManagerService extends IInterface {
    void appendUserLog(Bundle b);
    void executeCardCommand(int a, String b, String c, String d);
    void registerBackupInfoCollector(IBackupInfoReporter reporter);
    public static abstract class Stub {
        public static IActionManagerService asInterface(IBinder obj) { return null; }
    }
}
'@

# 10. com.lge.lgdynamicactionbar.*
Write-Java 'com\lge\lgdynamicactionbar\CoordinatorLayout.java' @'
package com.lge.lgdynamicactionbar;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.LinearLayout;
public class CoordinatorLayout extends LinearLayout {
    public CoordinatorLayout(Context c) { super(c); setOrientation(VERTICAL); }
    public CoordinatorLayout(Context c, AttributeSet a) { super(c, a); setOrientation(VERTICAL); }
    public CoordinatorLayout(Context c, AttributeSet a, int d) { super(c, a, d); setOrientation(VERTICAL); }
}
'@

Write-Java 'com\lge\lgdynamicactionbar\AppBarLayout.java' @'
package com.lge.lgdynamicactionbar;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.LinearLayout;
public class AppBarLayout extends LinearLayout {
    public AppBarLayout(Context c) { super(c); }
    public AppBarLayout(Context c, AttributeSet a) { super(c, a); }
    public AppBarLayout(Context c, AttributeSet a, int d) { super(c, a, d); }
    public void setAppBarTitle(String title) {}
    public void setExpanded(boolean expanded) {}
}
'@

Write-Java 'com\lge\lgdynamicactionbar\CollapsingToolbarLayout.java' @'
package com.lge.lgdynamicactionbar;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.FrameLayout;
public class CollapsingToolbarLayout extends FrameLayout {
    public CollapsingToolbarLayout(Context c) { super(c); }
    public CollapsingToolbarLayout(Context c, AttributeSet a) { super(c, a); }
    public CollapsingToolbarLayout(Context c, AttributeSet a, int d) { super(c, a, d); }
}
'@

# 11. com.lge.sui.widget.*
Write-Java 'com\lge\sui\widget\control\color\SUIColor.java' @'
package com.lge.sui.widget.control.color;
public class SUIColor {
    public SUIColor(int c) {}
    public SUIColor(int a, int b, boolean c) {}
    public SUIColor(int[] c) {}
}
'@

Write-Java 'com\lge\sui\widget\control\SUIColorPickerRuby.java' @'
package com.lge.sui.widget.control;
import android.content.Context;
import android.view.View;
public class SUIColorPickerRuby extends View {
    public SUIColorPickerRuby(Context c) { super(c); }
    public interface OnColorChangedListener {
        void onColorChanged(int color);
    }
}
'@

Write-Java 'com\lge\sui\widget\dialog\SUIColorPickerDialogRuby.java' @'
package com.lge.sui.widget.dialog;
import android.app.AlertDialog;
import android.content.Context;
import com.lge.sui.widget.control.SUIColorPickerRuby;
import com.lge.sui.widget.control.color.SUIColor;
public class SUIColorPickerDialogRuby extends AlertDialog {
    public interface OnButtonHandler {
        void onCancel(SUIColorPickerRuby picker);
        void onSet(SUIColorPickerRuby picker);
    }
    protected SUIColorPickerDialogRuby(Context ctx) { super(ctx); }
    public void setOnButtonHandler(OnButtonHandler h) {}
    @Override public void setTitle(CharSequence title) { super.setTitle(title); }
    public static class Builder {
        private final Context mCtx;
        public Builder(Context ctx, SUIColorPickerRuby.OnColorChangedListener l) { mCtx = ctx; }
        public Builder setInitialColor(SUIColor c) { return this; }
        public Builder setPreviewColor(int c) { return this; }
        public Builder setSeamlessSelectionEnabled(boolean b) { return this; }
        public Builder setType(int t) { return this; }
        public Builder useRecentlyUsedColorsView(boolean b, String s) { return this; }
        public SUIColorPickerDialogRuby build() { return new SUIColorPickerDialogRuby(mCtx); }
    }
}
'@

# 12. com.lge.shim.LgeResLoader & LGSharedPreferences
Write-Java 'com\lge\shim\LgeResLoader.java' @'
package com.lge.shim;
import android.content.Context;
import android.content.res.AssetManager;
import java.io.File;
import java.lang.reflect.Method;
public class LgeResLoader {
    public static void init(Context ctx) {
        if (ctx == null) return;
        String[] paths = new String[] {
            "/system/framework/lge-res/lge-res.apk",
            "/data/local/tmp/lge-res.apk"
        };
        try {
            AssetManager am = ctx.getAssets();
            Method m = AssetManager.class.getMethod("addAssetPath", String.class);
            for (String p : paths) {
                if (new File(p).canRead()) {
                    m.invoke(am, p);
                }
            }
        } catch (Throwable ignored) {}
    }
}
'@

Write-Java 'com\lge\shim\LGSharedPreferences.java' @'
package com.lge.shim;
import android.content.Context;
import android.content.SharedPreferences;
import java.util.Map;
import java.util.Set;

public class LGSharedPreferences implements SharedPreferences {
    private final SharedPreferences mBase;
    private LGSharedPreferences(SharedPreferences base) { mBase = base; }
    public static LGSharedPreferences get(Context ctx, String name, int mode) {
        return new LGSharedPreferences(ctx.getSharedPreferences(name, mode));
    }
    @Override public Map<String, ?> getAll() { return mBase.getAll(); }
    @Override public String getString(String k, String d) { return mBase.getString(k, d); }
    @Override public Set<String> getStringSet(String k, Set<String> d) { return mBase.getStringSet(k, d); }
    @Override public int getInt(String k, int d) { return mBase.getInt(k, d); }
    @Override public long getLong(String k, long d) { return mBase.getLong(k, d); }
    @Override public float getFloat(String k, float d) { return mBase.getFloat(k, d); }
    @Override public boolean getBoolean(String k, boolean d) { return mBase.getBoolean(k, d); }
    @Override public boolean contains(String k) { return mBase.contains(k); }
    @Override public Editor edit() { return mBase.edit(); }
    @Override public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
        mBase.registerOnSharedPreferenceChangeListener(l);
    }
    @Override public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l) {
        mBase.unregisterOnSharedPreferenceChangeListener(l);
    }
}
'@

# 13. com.lge.shim.RecentTaskInfoEx & ActivityManagerEx & DisplayManagerExCompat
Write-Java 'com\lge\shim\RecentTaskInfoEx.java' @'
package com.lge.shim;
import android.app.ActivityManager;
public class RecentTaskInfoEx extends ActivityManager.RecentTaskInfo {
    public boolean isPinnedInRecent = false;
}
'@

Write-Java 'com\lge\shim\ActivityManagerEx.java' @'
package com.lge.shim;
import android.app.ActivityManager;
import java.util.Collections;
import java.util.List;

public class ActivityManagerEx {
    private final ActivityManager mAm;
    private ActivityManagerEx(ActivityManager am) { mAm = am; }
    public static ActivityManagerEx wrap(Object obj) {
        return new ActivityManagerEx(obj instanceof ActivityManager ? (ActivityManager) obj : null);
    }
    public List<RecentTaskInfoEx> getRecentTasksForUserEx(int maxNum, int flags, int userId) {
        return Collections.emptyList();
    }
    @SuppressWarnings("deprecation")
    public List<ActivityManager.RunningServiceInfo> getRunningServices(int maxNum) {
        if (mAm != null) {
            try { return mAm.getRunningServices(maxNum); } catch (Throwable ignored) {}
        }
        return Collections.emptyList();
    }
    public boolean inMultiWindowMode() { return false; }
    public boolean isMatchingActivityInTop(int a, int b) { return false; }
    public boolean moveToDisplayEx(int displayId) { return false; }
    public void updateFlag(int a, int b) {}
}
'@

Write-Java 'com\lge\shim\DisplayManagerExCompat.java' @'
package com.lge.shim;
import android.os.IBinder;
import android.os.Parcel;
public class DisplayManagerExCompat {
    public static int getCoverDisplayState() {
        return 1;
    }
}
'@

Write-Java 'com\lge\shim\SafeContentResolver.java' @'
package com.lge.shim;
import android.content.ContentResolver;
import android.net.Uri;
import android.os.Bundle;
public class SafeContentResolver {
    public static Bundle call(ContentResolver cr, Uri uri, String method, String arg, Bundle extras) {
        if (cr == null || uri == null) return null;
        try {
            return cr.call(uri, method, arg, extras);
        } catch (Throwable ignored) {
            return null;
        }
    }
}
'@

Write-Java 'com\lge\shim\InternalCompat.java' @'
package com.lge.shim;
import android.content.Context;
import android.content.res.Resources;
public class InternalCompat {
    public static float getWindowCornerRadius(Context ctx) {
        try {
            Class<?> c = Class.forName("com.android.internal.policy.ScreenDecorationsUtils");
            return (Float) c.getMethod("getWindowCornerRadius", Context.class).invoke(null, ctx);
        } catch (Throwable ignored) { return 0f; }
    }
    public static float getWindowCornerRadius(Resources res) {
        try {
            Class<?> c = Class.forName("com.android.internal.policy.ScreenDecorationsUtils");
            return (Float) c.getMethod("getWindowCornerRadius", Resources.class).invoke(null, res);
        } catch (Throwable ignored) { return 0f; }
    }
    public static boolean supportsRoundedCornersOnWindows(Resources res) {
        try {
            Class<?> c = Class.forName("com.android.internal.policy.ScreenDecorationsUtils");
            return (Boolean) c.getMethod("supportsRoundedCornersOnWindows", Resources.class).invoke(null, res);
        } catch (Throwable ignored) { return true; }
    }
    public static float dist(float x1, float y1, float x2, float y2) {
        return (float) Math.hypot(x2 - x1, y2 - y1);
    }
    public static void openDs2LauncherPicker(Context ctx) {
        if (ctx == null) return;
        try {
            android.content.Intent i = new android.content.Intent("com.lgvelvet.ds2pill.CMD");
            i.setPackage("com.lgvelvet.ds2pill");
            i.putExtra("cmd", "PICKER");
            ctx.sendBroadcast(i);
        } catch (Throwable ignored) {}
    }
    public static void ensureMinBottomInset(android.graphics.Rect r) {
        if (r != null && r.bottom < 36) {
            r.bottom = 36;
        }
    }
}
'@

$env:JAVA_HOME = "$tools\jdk17"
$env:PATH = "$tools\jdk17\bin;$env:PATH"
$javaFiles = Get-ChildItem $shimSrc -Recurse -Filter '*.java' | ForEach-Object { $_.FullName }
& $javac -source 8 -target 8 -bootclasspath $androidJar -d $shimCls $javaFiles
if ($LASTEXITCODE -ne 0) { throw "javac failed" }
$clsFiles = Get-ChildItem $shimCls -Recurse -Filter '*.class' | ForEach-Object { "`"$($_.FullName)`"" }
& cmd /c "`"$d8`" --min-api 28 --output `"$shimDex`" $($clsFiles -join ' ')"
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }
Get-Item "$shimDex\classes.dex" | Select-Object Name,Length
