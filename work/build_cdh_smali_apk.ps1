$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu'
$tools = "$root\tools"
$work = "$root\work"
$env:JAVA_HOME = "$tools\jdk17"
$env:PATH = "$tools\jdk17\bin;$env:PATH"

$java = "$tools\jdk17\bin\java.exe"
$keytool = "$tools\jdk17\bin\keytool.exe"
$zipalign = "$tools\build-tools\zipalign.exe"
$apksigner = "$tools\build-tools\apksigner.bat"

# 0. Ensure shim is rebuilt
& powershell -ExecutionPolicy Bypass -File "$work\build_cdh_shim.ps1"

$bld = "$work\cdh_smali_build"
Remove-Item $bld -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item "$work\cdh_smali" $bld -Recurse -Force

# Copy already-patched resources, AndroidManifest, and apktool.yml from cdh_build
Remove-Item "$bld\res" -Recurse -Force
Copy-Item "$work\cdh_build\res" "$bld\res" -Recurse -Force
Copy-Item "$work\cdh_build\AndroidManifest.xml" "$bld\AndroidManifest.xml" -Force
Copy-Item "$work\cdh_build\apktool.yml" "$bld\apktool.yml" -Force
Remove-Item "$bld\resources.arsc" -Force -ErrorAction SilentlyContinue

# Inject shim classes2.dex
Copy-Item "$work\lge_shim\dex\classes.dex" "$bld\classes2.dex" -Force

function Patch-Exact($path, $old, $new, $label) {
  $txt = [System.IO.File]::ReadAllText($path)
  if (!$txt.Contains($old)) { throw "Patch target not found for $label in $path" }
  $txt = $txt.Replace($old, $new)
  [System.IO.File]::WriteAllText($path, $txt, [System.Text.UTF8Encoding]::new($false))
  Write-Output "Patched: $label"
}

# 1. LauncherApplication.smali: init LgeResLoader + remove NotificationListener.register/unregisterSystemService
$la = "$bld\smali\com\lge\secondlauncher\LauncherApplication.smali"
Patch-Exact $la "    invoke-super {p0}, Landroid/app/Application;->onCreate()V" "    invoke-super {p0}, Landroid/app/Application;->onCreate()V`r`n`r`n    invoke-static {p0}, Lcom/lge/shim/LgeResLoader;->init(Landroid/content/Context;)V" "LauncherApplication.onCreate LgeResLoader"
Patch-Exact $la "    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->getInstance()Lcom/android/launcher3/notification/NotificationListener;`r`n`r`n    move-result-object v0`r`n`r`n    invoke-virtual {v0, p0}, Lcom/android/launcher3/notification/NotificationListener;->registerSystemService(Landroid/content/Context;)V" "    # removed NotificationListener.registerSystemService" "LauncherApplication skip registerSystemService"
Patch-Exact $la "    invoke-static {}, Lcom/android/launcher3/notification/NotificationListener;->getInstance()Lcom/android/launcher3/notification/NotificationListener;`r`n`r`n    move-result-object v0`r`n`r`n    invoke-virtual {v0}, Lcom/android/launcher3/notification/NotificationListener;->unregisterSystemService()V" "    # removed NotificationListener.unregisterSystemService" "LauncherApplication skip unregisterSystemService"

# 2. LauncherExtension.smali: also call LgeResLoader.init(this) in onCreate
$le = "$bld\smali\com\lge\secondlauncher\LauncherExtension.smali"
$leTxt = [System.IO.File]::ReadAllText($le)
$leTarget = "invoke-super {p0, p1}, Lcom/android/launcher3/Launcher;->onCreate(Landroid/os/Bundle;)V"
if ($leTxt.Contains($leTarget)) {
  $leTxt = $leTxt.Replace($leTarget, "invoke-static {p0}, Lcom/lge/shim/LgeResLoader;->init(Landroid/content/Context;)V`r`n`r`n    $leTarget")
  [System.IO.File]::WriteAllText($le, $leTxt, [System.Text.UTF8Encoding]::new($false))
  Write-Output "Patched: LauncherExtension.onCreate LgeResLoader"
}

# 3. LGInvariantDeviceProfile.smali: return null for get_grid_info ContentResolver.call
$idp = "$bld\smali\com\lge\secondlauncher\profile\LGInvariantDeviceProfile.smali"
$idpTxt = [System.IO.File]::ReadAllText($idp)
$gridCall = "    invoke-virtual {v0, v1, v2, v3, v3}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;`r`n`r`n    move-result-object v0"
if (!$idpTxt.Contains($gridCall)) { throw "LGInvariantDeviceProfile gridCall not found" }
$idpTxt = $idpTxt.Replace($gridCall, "    const/4 v0, 0x0")
[System.IO.File]::WriteAllText($idp, $idpTxt, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: LGInvariantDeviceProfile gridCall fallback"

# 4. Utilities.smali: short-circuit isLowDisplay() to false (avoids getDensityDeviceStable, 0x20600ab, SurfaceControl.getInternalDisplayToken)
$ut = "$bld\smali\com\android\launcher3\Utilities.smali"
Patch-Exact $ut ".method public static isLowDisplay(Landroid/content/res/Resources;)Z`r`n    .locals 9" ".method public static isLowDisplay(Landroid/content/res/Resources;)Z`r`n    .locals 9`r`n    const/4 v0, 0x0`r`n    return v0" "Utilities.isLowDisplay = false"

# 5. WindowUtils.smali: short-circuit hasNavigationBar(I)Z to true (avoids IWindowManager.hasNavigationBar crash if absent)
$wu = "$bld\smali\com\lge\secondlauncher\util\WindowUtils.smali"
Patch-Exact $wu "    invoke-interface {v0, p0}, Landroid/view/IWindowManager;->hasNavigationBar(I)Z`r`n`r`n    move-result p0" "    const/4 p0, 0x1" "WindowUtils.hasNavigationBar = true"

# 6. HomescreenBlurManager.smali: avoid IWindowManager.screenshotWallpaper()
$hb = "$bld\smali\com\lge\secondlauncher\wallpaperblur\HomescreenBlurManager.smali"
Patch-Exact $hb "    invoke-interface {v0}, Landroid/view/IWindowManager;->screenshotWallpaper()Landroid/graphics/Bitmap;`r`n`r`n    move-result-object v0" "    goto :cond_0" "HomescreenBlurManager fallback to getWallpaperDrawable"

# 6b. Utilities.getCoverDisplayState(): avoid missing android.hardware.display.IDisplayManagerEx
$lgUt = "$bld\smali\com\lge\secondlauncher\util\Utilities.smali"
Patch-Exact $lgUt ".method public static getCoverDisplayState()I`r`n    .locals 1" ".method public static getCoverDisplayState()I`r`n    .locals 1`r`n    invoke-static {}, Lcom/lge/shim/DisplayManagerExCompat;->getCoverDisplayState()I`r`n    move-result v0`r`n    return v0" "LG Utilities.getCoverDisplayState shim"

# 6b2. AllAppsSearch.smali: null-guard mExitButton (0x20e00e6 may not exist in AOSP SearchView)
$aas = "$bld\smali\com\lge\secondlauncher\allapps\AllAppsSearch.smali"
Patch-Exact $aas "    iput-object v0, p0, Lcom/lge/secondlauncher/allapps/AllAppsSearch;->mExitButton:Landroid/widget/ImageView;`r`n`r`n    const/4 v1, 0x0`r`n`r`n    .line 75`r`n    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V" "    iput-object v0, p0, Lcom/lge/secondlauncher/allapps/AllAppsSearch;->mExitButton:Landroid/widget/ImageView;`r`n`r`n    if-eqz v0, :cond_1`r`n`r`n    const/4 v1, 0x0`r`n`r`n    .line 75`r`n    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V" "AllAppsSearch null-guard mExitButton setVisibility"
Patch-Exact $aas "    iget-object p1, p0, Lcom/lge/secondlauncher/allapps/AllAppsSearch;->mExitButton:Landroid/widget/ImageView;`r`n`r`n    invoke-virtual {p1}, Landroid/widget/ImageView;->requestFocus()Z" "    iget-object p1, p0, Lcom/lge/secondlauncher/allapps/AllAppsSearch;->mExitButton:Landroid/widget/ImageView;`r`n`r`n    if-eqz p1, :cond_skip_focus`r`n`r`n    invoke-virtual {p1}, Landroid/widget/ImageView;->requestFocus()Z`r`n`r`n    :cond_skip_focus" "AllAppsSearch null-guard mExitButton requestFocus"

# 6c. Widen catch blocks around Android-10 ActivityTaskManager/IWindowManager hidden APIs to Throwable
$catchTargets = @(
  "$bld\smali\com\android\systemui\shared\system\TaskStackChangeListeners.smali",
  "$bld\smali\com\android\systemui\shared\system\ActivityManagerWrapper`$5.smali",
  "$bld\smali\com\android\systemui\shared\system\ActivityManagerWrapper`$6.smali",
  "$bld\smali\com\android\systemui\shared\system\ActivityManagerWrapper`$7.smali",
  "$bld\smali\com\android\systemui\shared\system\ActivityManagerWrapper`$8.smali",
  "$bld\smali\com\android\systemui\shared\system\WindowManagerWrapper.smali",
  "$bld\smali\com\android\quickstep\OverviewInputConsumer.smali"
)
foreach ($ct in $catchTargets) {
  $t = [System.IO.File]::ReadAllText($ct)
  $t = $t.Replace('.catch Landroid/os/RemoteException;', '.catch Ljava/lang/Throwable;').Replace('.catch Ljava/lang/Exception;', '.catch Ljava/lang/Throwable;')
  [System.IO.File]::WriteAllText($ct, $t, [System.Text.UTF8Encoding]::new($false))
}
$amw = "$bld\smali\com\android\systemui\shared\system\ActivityManagerWrapper.smali"
$amwLines = [System.IO.File]::ReadAllLines($amw)
for ($i = 0; $i -lt $amwLines.Length; $i++) {
  if ($amwLines[$i] -match '\.catch (Landroid/os/RemoteException;|Ljava/lang/Exception;)' -and $i -ne 577) {
    $amwLines[$i] = $amwLines[$i].Replace('Landroid/os/RemoteException;', 'Ljava/lang/Throwable;').Replace('Ljava/lang/Exception;', 'Ljava/lang/Throwable;')
  }
}
[System.IO.File]::WriteAllLines($amw, $amwLines, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: widened ActivityTaskManager/IWindowManager catches to Throwable"

# 6d. LGActivityUtil.updateLockTaskPackage: skip privileged/removed IActivityManager.updateLockTaskPackages
$lgAct = "$bld\smali\com\lge\secondlauncher\util\LGActivityUtil.smali"
Patch-Exact $lgAct ".method public static updateLockTaskPackage(Landroid/content/Context;)V`r`n    .locals 2" ".method public static updateLockTaskPackage(Landroid/content/Context;)V`r`n    .locals 2`r`n    return-void" "LGActivityUtil.updateLockTaskPackage skip"

# 6e. LgeReflectionUtil: replace `new RuntimeException(...); throw p1` with type-safe return per method!
$lru = "$bld\smali\com\lge\lgewidgetlib\LgeReflectionUtil.smali"
$lruLines = [System.IO.File]::ReadAllLines($lru)
$curRet = ''
$outLines = New-Object System.Collections.Generic.List[string]
for ($i = 0; $i -lt $lruLines.Length; $i++) {
  $ln = $lruLines[$i]
  if ($ln -match '^\.method .*\)(.+)$') { $curRet = $Matches[1] }
  if ($ln -match 'invoke-direct \{p1, p0\}, Ljava/lang/RuntimeException;-><init>' -and
      $i + 2 -lt $lruLines.Length -and $lruLines[$i+2].Trim() -eq 'throw p1') {
    if ($curRet -eq 'V') {
      $outLines.Add('    return-void')
    } elseif ($curRet -eq 'I' -or $curRet -eq 'Z') {
      $outLines.Add('    const/4 p1, 0x0')
      $outLines.Add('    return p1')
    } else {
      $outLines.Add('    const/4 p1, 0x0')
      $outLines.Add('    return-object p1')
    }
    $i += 2
    continue
  }
  $outLines.Add($ln)
}
[System.IO.File]::WriteAllLines($lru, $outLines, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: LgeReflectionUtil type-safe returns on reflection failure"

# 6f. PackageUtils.isPackageOnSdcard: ApplicationInfo.isExternalAsec() removed in modern Android
$pu = "$bld\smali\com\lge\secondlauncher\util\PackageUtils.smali"
$t = [System.IO.File]::ReadAllText($pu)
$t = $t.Replace("    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->isExternalAsec()Z`r`n`r`n    move-result p0", "    const/4 p0, 0x0")
$t = $t.Replace("    invoke-virtual {p0}, Landroid/content/pm/ApplicationInfo;->isExternalAsec()Z`n`n    move-result p0", "    const/4 p0, 0x0")
[System.IO.File]::WriteAllText($pu, $t, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: PackageUtils.isPackageOnSdcard remove isExternalAsec()"

# 6g. UserManagerCompatV17/VL/VN: UserManager.isDual(int) and getDualUserId() removed in AOSP
foreach ($umf in @('UserManagerCompatV17.smali', 'UserManagerCompatVL.smali', 'UserManagerCompatVN.smali')) {
  $p = "$bld\smali\com\android\launcher3\compat\$umf"
  if (Test-Path $p) {
    $u = [System.IO.File]::ReadAllText($p)
    $u = $u.Replace("    invoke-virtual {v0}, Landroid/os/UserManager;->getDualUserId()I`r`n`r`n    move-result v0", "    const/4 v0, 0x0")
    $u = $u.Replace("    invoke-virtual {v0}, Landroid/os/UserManager;->getDualUserId()I`n`n    move-result v0", "    const/4 v0, 0x0")
    $u = $u.Replace("    invoke-static {p1}, Landroid/os/UserManager;->isDual(I)Z`r`n`r`n    move-result p1", "    const/4 p1, 0x0")
    $u = $u.Replace("    invoke-static {p1}, Landroid/os/UserManager;->isDual(I)Z`n`n    move-result p1", "    const/4 p1, 0x0")
    [System.IO.File]::WriteAllText($p, $u, [System.Text.UTF8Encoding]::new($false))
  }
}
Write-Output "Patched: UserManagerCompat remove LG DualApp calls"

# 6h. LauncherState.onStateEnabled: WindowManager$LayoutParams.lgPrivateFlags does not exist in AOSP
$ls = "$bld\smali\com\android\launcher3\LauncherState.smali"
$lst = [System.IO.File]::ReadAllText($ls)
$lst = [regex]::Replace($lst, '(?s)    if-eqz v0, :cond_1\s+\.line 237.*?LGLog;->d\(Ljava/lang/String;Ljava/lang/String;\)V\s+:cond_1', "    :cond_1")
[System.IO.File]::WriteAllText($ls, $lst, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: LauncherState.onStateEnabled remove lgPrivateFlags"

# 6i. LGDebugModeView: hide red userdebug watermark
$dmv = "$bld\smali\com\lge\secondlauncher\debug\LGDebugModeView.smali"
$dmvt = [System.IO.File]::ReadAllText($dmv)
$dmvt = $dmvt.Replace("    if-eqz p3, :cond_2", "    goto :cond_2")
$dmvt = $dmvt.Replace("    .line 46`r`n    new-instance v0", "    return-void`r`n    .line 46`r`n    new-instance v0")
$dmvt = $dmvt.Replace("    .line 46`n    new-instance v0", "    return-void`n    .line 46`n    new-instance v0")
[System.IO.File]::WriteAllText($dmv, $dmvt, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: LGDebugModeView hide userdebug watermark"

# 6j. Hotseat.setupAllAppsButton: hide 6-dot white apps icon safely (View.GONE)
$hs = "$bld\smali\com\android\launcher3\Hotseat.smali"
$hst = [System.IO.File]::ReadAllText($hs)
$hst = $hst.Replace("    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V", "    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V`r`n    const/16 v2, 0x8`r`n    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V")
[System.IO.File]::WriteAllText($hs, $hst, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: Hotseat.setupAllAppsButton View.GONE"

# 6k. AllAppsHost$2 (3-dots overflow next to search): open DS2 Launcher Picker
$aah2 = "$bld\smali\com\lge\secondlauncher\allapps\AllAppsHost`$2.smali"
$aah2t = [System.IO.File]::ReadAllText($aah2)
$aah2t = $aah2t.Replace("    invoke-virtual {p1}, Lcom/lge/secondlauncher/allapps/AllAppsHost;->showOptionsMenu()V", "    invoke-virtual {p1}, Lcom/lge/secondlauncher/allapps/AllAppsHost;->getContext()Landroid/content/Context;`r`n    move-result-object v0`r`n    invoke-static {v0}, Lcom/lge/shim/InternalCompat;->openDs2LauncherPicker(Landroid/content/Context;)V")
[System.IO.File]::WriteAllText($aah2, $aah2t, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: AllAppsHost$2 opens DS2 Launcher Picker"

# 6l. DeviceProfile.updateInsets: reserve bottom inset for DS2 gesture pill
$dpf = "$bld\smali\com\android\launcher3\DeviceProfile.smali"
$dpft = [System.IO.File]::ReadAllText($dpf)
$dpft = $dpft.Replace("    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V", "    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V`r`n    invoke-static {v0}, Lcom/lge/shim/InternalCompat;->ensureMinBottomInset(Landroid/graphics/Rect;)V")
[System.IO.File]::WriteAllText($dpf, $dpft, [System.Text.UTF8Encoding]::new($false))
Write-Output "Patched: DeviceProfile.updateInsets min bottom inset"

# 7. Global smali type rewrites: LGSharedPreferences, LGPreferenceFragment, ActivityManagerEx, RecentTaskInfoEx
$smaliFiles = Get-ChildItem "$bld\smali" -Recurse -Filter '*.smali'
foreach ($sf in $smaliFiles) {
  $s = [System.IO.File]::ReadAllText($sf.FullName)
  $orig = $s
  if ($s.Contains('check-cast v0, Landroid/app/ActivityManagerEx;')) {
    $s = $s.Replace('check-cast v0, Landroid/app/ActivityManagerEx;', "invoke-static {v0}, Lcom/lge/shim/ActivityManagerEx;->wrap(Ljava/lang/Object;)Lcom/lge/shim/ActivityManagerEx;`r`n    move-result-object v0")
  }
  if ($s.Contains('Landroid/app/ActivityManagerEx;')) {
    $s = $s.Replace('Landroid/app/ActivityManagerEx;', 'Lcom/lge/shim/ActivityManagerEx;')
  }
  if ($s.Contains('Landroid/app/RecentTaskInfoEx;')) {
    $s = $s.Replace('Landroid/app/RecentTaskInfoEx;', 'Lcom/lge/shim/RecentTaskInfoEx;')
  }
  if ($s.Contains('Landroid/app/LGSharedPreferences;')) {
    $s = $s.Replace('Landroid/app/LGSharedPreferences;', 'Lcom/lge/shim/LGSharedPreferences;')
  }
  if ($s.Contains('Landroid/preference/LGPreferenceFragment;')) {
    $s = $s.Replace('Landroid/preference/LGPreferenceFragment;', 'Landroid/preference/PreferenceFragment;')
  }
  if ($s.Contains('Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;')) {
    $s = [regex]::Replace($s, 'invoke-virtual (\{[^}]+\}), Landroid/content/ContentResolver;->call\(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;\)Landroid/os/Bundle;', 'invoke-static $1, Lcom/lge/shim/SafeContentResolver;->call(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;')
  }
  if ($s.Contains('Lcom/android/internal/policy/ScreenDecorationsUtils;->')) {
    $s = $s.Replace('Lcom/android/internal/policy/ScreenDecorationsUtils;->', 'Lcom/lge/shim/InternalCompat;->')
  }
  if ($s.Contains('Landroid/util/MathUtils;->dist(FFFF)F')) {
    $s = $s.Replace('Landroid/util/MathUtils;->dist(FFFF)F', 'Lcom/lge/shim/InternalCompat;->dist(FFFF)F')
  }
  if ($s -ne $orig) {
    [System.IO.File]::WriteAllText($sf.FullName, $s, [System.Text.UTF8Encoding]::new($false))
    Write-Output "Rewrote LG Android types in $($sf.Name)"
  }
}

# 8. Build, zipalign, sign
$unsigned = "$work\CoverDisplayHome_unsigned.apk"
$aligned = "$work\CoverDisplayHome_aligned.apk"
$signed = "$work\CoverDisplayHome_patched.apk"
Remove-Item $unsigned,$aligned,$signed -Force -ErrorAction SilentlyContinue

& $java -jar "$tools\apktool.jar" b $bld -p "$work\apktool_fw" -o $unsigned
if ($LASTEXITCODE -ne 0) { throw "apktool b failed" }
& $zipalign -p -f 4 $unsigned $aligned
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }
$ks = "$work\cdh.jks"
& cmd /c "`"$apksigner`" sign --ks `"$ks`" --ks-pass pass:android --key-pass pass:android --min-sdk-version 28 --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --out `"$signed`" `"$aligned`""
if ($LASTEXITCODE -ne 0) { throw "apksigner failed" }
Get-Item $signed | Select-Object Name,Length
