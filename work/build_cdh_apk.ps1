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

$srcRes = "$work\cdh_res"
$bld = "$work\cdh_build"
Remove-Item $bld -Recurse -Force -ErrorAction SilentlyContinue
Copy-Item $srcRes $bld -Recurse -Force

# 1. Inject our shim DEX as classes2.dex and NOP NotificationListener.registerSystemService in classes.dex
Copy-Item "$work\lge_shim\dex\classes.dex" "$bld\classes2.dex" -Force

$c1 = "$bld\classes.dex"
$dexBytes = [System.IO.File]::ReadAllBytes($c1)
$onCreateBytes = ($dexBytes[0x369584..0x369591] | ForEach-Object { $_.ToString('x2') }) -join ''
$onTermBytes = ($dexBytes[0x3695b2..0x3695bf] | ForEach-Object { $_.ToString('x2') }) -join ''
if ($onCreateBytes -eq '71001f7800000c006e2029782000') {
  for ($i = 0x369584; $i -le 0x369591; $i++) { $dexBytes[$i] = 0 }
} else { throw "Unexpected onCreate bytes: $onCreateBytes" }
if ($onTermBytes -eq '71001f7800000c006e102e780000') {
  for ($i = 0x3695b2; $i -le 0x3695bf; $i++) { $dexBytes[$i] = 0 }
} else { throw "Unexpected onTerm bytes: $onTermBytes" }
# Patch LGInvariantDeviceProfile.initResources (0x3b3400..0x3b3407): ContentResolver.call(CONTENT_URI, "get_grid_info") -> v0 = null
$gridCallBytes = ($dexBytes[0x3b3400..0x3b3407] | ForEach-Object { $_.ToString('x2') }) -join ''
if ($gridCallBytes -eq '6e53b00310320c00') {
  $dexBytes[0x3b3400] = 0x12; $dexBytes[0x3b3401] = 0x00
  for ($i = 0x3b3402; $i -le 0x3b3407; $i++) { $dexBytes[$i] = 0 }
} else { throw "Unexpected gridCall bytes: $gridCallBytes" }
$sha1 = [System.Security.Cryptography.SHA1]::Create()
$h = $sha1.ComputeHash($dexBytes, 32, $dexBytes.Length - 32)
[Array]::Copy($h, 0, $dexBytes, 12, 20)
$MOD = 65521; [uint32]$s1 = 1; [uint32]$s2 = 0
for ($i = 12; $i -lt $dexBytes.Length; $i++) { $s1 = ($s1 + $dexBytes[$i]) % $MOD; $s2 = ($s2 + $s1) % $MOD }
$adler = ([uint32]($s2 -shl 16) -bor $s1)
[Array]::Copy([BitConverter]::GetBytes($adler), 0, $dexBytes, 8, 4)
[System.IO.File]::WriteAllBytes($c1, $dexBytes)

# 2. Replace @com.lge:* and ?com.lge:* references in res/ XMLs with exact stock values/AOSP equivalents
$replacements = [ordered]@{
  '?com.lge:expandActionBarSize' = '?android:actionBarSize'
  '?com.lge:colorActionBarIcon' = '?android:colorControlNormal'
  '?com.lge:descriptionTextViewStyle' = '?android:textAppearanceSmall'
  '?com.lge:textColorPrimaryType5' = '?android:textColorPrimary'
  '@com.lge:drawable/content_foreground' = '@android:drawable/list_selector_background'
  '@com.lge:style/Theme.LGE.Default.Wallpaper.NoTitleBar' = '@android:style/Theme.DeviceDefault.Wallpaper.NoTitleBar'
  '@com.lge:style/Theme.LGE.White.Dialog.NoActionBar' = '@android:style/Theme.DeviceDefault.Light.Dialog'
  '@com.lge:style/Theme.LGE.Default' = '@android:style/Theme.DeviceDefault.Light'
  '@com.lge:style/Widget.Material.SearchView.ActionBar' = '@android:style/Widget.Material.SearchView'
  '@com.lge:color/action_bar_title_text_color' = '#ff262626'
  '@com.lge:color/color_accent_ui' = '#ff00b13a'
  '@com.lge:color/component_background_color' = '#ffe9e9e9'
  '@com.lge:color/component_text_color' = '#ff00b13a'
  '@com.lge:color/list_divider_color' = '#ffe6e6e6'
  '@com.lge:color/list_separator_background_color' = '#ffffffff'
  '@com.lge:color/list_separator_text_color' = '#ff7f7f7f'
  '@com.lge:color/primary_text_default_material_light' = '#ff262626'
  '@com.lge:dimen/preference_item_icon_width' = '36.0dp'
  '@com.lge:dimen/type_a02_sp' = '12.0sp'
  '@com.lge:dimen/type_ae02_dp' = '11.0dp'
  '@com.lge:dimen/type_ai01_dp' = '15.0dp'
  '@com.lge:dimen/type_am01_dp' = '19.0dp'
  '@com.lge:dimen/type_as01_sp' = '25.0sp'
  '@com.lge:dimen/type_b01_dp' = '12.0dp'
  '@com.lge:dimen/type_b02_dp' = '12.0dp'
  '@com.lge:dimen/type_c01_dp' = '15.0dp'
  '@com.lge:dimen/type_cc01_dp' = '51.0dp'
  '@com.lge:dimen/type_d01_sp' = '16.0sp'
  '@com.lge:dimen/type_d03_dp' = '16.0dp'
  '@com.lge:dimen/type_d03_sp' = '16.0sp'
  '@com.lge:dimen/type_du01_dp' = '14.0dp'
  '@com.lge:dimen/type_e01_sp' = '18.0sp'
  '@com.lge:dimen/type_f02_dp' = '20.0dp'
}

$xmlFiles = Get-ChildItem "$bld\res" -Recurse -Filter '*.xml'
foreach ($f in $xmlFiles) {
  $txt = [System.IO.File]::ReadAllText($f.FullName)
  $orig = $txt
  foreach ($k in $replacements.Keys) {
    if ($txt.Contains($k)) { $txt = $txt.Replace($k, $replacements[$k]) }
  }
  $txt = [regex]::Replace($txt, '\s+lge:[A-Za-z0-9_]+="[^"]*"', '')
  $txt = [regex]::Replace($txt, '\s+xmlns:lge="http://schemas\.android\.com/apk/res/com\.lge"', '')
  if ($txt -ne $orig) {
    [System.IO.File]::WriteAllText($f.FullName, $txt, [System.Text.UTF8Encoding]::new($false))
  }
}

$left = Select-String -Path "$bld\res\**\*.xml" -Pattern '[@\?]com\.lge:'
if ($left) {
  $left | Select-Object Filename,LineNumber,Line
  throw "Remaining com.lge: references found!"
}

# 3. Patch AndroidManifest.xml: add SECONDARY_HOME to AllAppsLauncherExtension
$manifestPath = "$bld\AndroidManifest.xml"
$m = [System.IO.File]::ReadAllText($manifestPath)
$targetBlock = '<activity android:clearTaskOnLaunch="true" android:configChanges="keyboard|keyboardHidden|mcc|mnc|navigation|orientation|screenLayout|screenSize|smallestScreenSize" android:enabled="true" android:excludeFromRecents="true" android:icon="@mipmap/lg_iconframe_home_app" android:label="@string/application_name_for_UX4" android:launchMode="singleTask" android:name="com.lge.secondlauncher.AllAppsLauncherExtension"'
$idx = $m.IndexOf($targetBlock)
if ($idx -lt 0) { throw "AllAppsLauncherExtension block not found in AndroidManifest.xml" }
$catTarget = '<category android:name="android.intent.category.DEFAULT"/>'
$catIdx = $m.IndexOf($catTarget, $idx)
if ($catIdx -lt 0) { throw "DEFAULT category not found" }
$m = $m.Insert($catIdx + $catTarget.Length, "`n                <category android:name=`"android.intent.category.SECONDARY_HOME`"/>")
[System.IO.File]::WriteAllText($manifestPath, $m, [System.Text.UTF8Encoding]::new($false))

# 4. Build unsigned APK with apktool
$unsigned = "$work\CoverDisplayHome_unsigned.apk"
$aligned = "$work\CoverDisplayHome_aligned.apk"
$signed = "$work\CoverDisplayHome_patched.apk"
Remove-Item $unsigned,$aligned,$signed -Force -ErrorAction SilentlyContinue

& $java -jar "$tools\apktool.jar" b $bld -p "$work\apktool_fw" -o $unsigned
if ($LASTEXITCODE -ne 0) { throw "apktool b failed" }

# 5. Zipalign and sign
& $zipalign -p -f 4 $unsigned $aligned
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }

$ks = "$work\cdh.jks"
if (!(Test-Path $ks)) {
  & $keytool -genkeypair -keystore $ks -storepass 'android' -keypass 'android' -alias 'cdh' -keyalg RSA -keysize 2048 -validity 10000 -dname 'CN=CoverDisplayHome'
}
& cmd /c "`"$apksigner`" sign --ks `"$ks`" --ks-pass pass:android --key-pass pass:android --min-sdk-version 28 --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --out `"$signed`" `"$aligned`""
if ($LASTEXITCODE -ne 0) { throw "apksigner failed" }

Get-Item $signed | Select-Object Name,Length
