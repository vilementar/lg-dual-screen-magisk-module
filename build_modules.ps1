$ErrorActionPreference = "Stop"

$Base = "C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu"
$TarGz = Join-Path $Base "extracted\lg_velvet_blobs.tar.gz"
$UnpackDir = Join-Path $Base "extracted\rootfs"
$DsMod = Join-Path $Base "lg_velvet_dualscreen_ksu"
$ExMod = Join-Path $Base "lg_velvet_exclusives_ksu"
$OutDir = Join-Path $Base "dist"

if (!(Test-Path $TarGz)) { throw "Missing $TarGz" }
if (Test-Path $UnpackDir) { Remove-Item -Recurse -Force $UnpackDir }
New-Item -ItemType Directory -Force -Path $UnpackDir | Out-Null

Write-Host "Extracting tar.gz..."
& tar -xzf $TarGz -C $UnpackDir
if ($LASTEXITCODE -ne 0) { throw "tar extraction failed with $LASTEXITCODE" }

function Copy-Rel($RelSrc, $ModRoot, $RelDst = $null) {
    $Src = Join-Path $UnpackDir $RelSrc
    if (!(Test-Path $Src)) {
        Write-Host "[SKIP missing] $RelSrc"
        return $false
    }
    $TargetRel = if ($RelDst) { $RelDst } else { $RelSrc }
    $Dst = Join-Path $ModRoot $TargetRel
    $DstDir = Split-Path -Parent $Dst
    if (!(Test-Path $DstDir)) { New-Item -ItemType Directory -Force -Path $DstDir | Out-Null }
    Copy-Item -Force $Src $Dst
    return $true
}

function Build-VintfFragment {
    $ManifestSrc = Join-Path $UnpackDir "vendor\etc\vintf\manifest.xml"
    if (!(Test-Path $ManifestSrc)) { Write-Host "[WARN] Missing manifest.xml"; return }
    $Text = Get-Content -Raw -Encoding UTF8 $ManifestSrc
    $Wanted = @(
        "vendor.lge.hardware.accessory",
        "vendor.lge.hardware.accessory.uevent",
        "vendor.lge.hardware.coverdisplay",
        "vendor.lge.hardware.display.brightness",
        "vendor.lge.hardware.display.uevent",
        "vendor.lge.hardware.dualscreen",
        "vendor.lge.hardware.lpwg",
        "vendor.lge.hardware.touch",
        "vendor.lge.hardware.usb",
        "vendor.lge.hardware.usb.uevent"
    )
    $Matches = [regex]::Matches($Text, '<hal\b[^>]*>.*?</hal>', [System.Text.RegularExpressions.RegexOptions]::Singleline)
    $Selected = New-Object System.Collections.Generic.List[string]
    foreach ($m in $Matches) {
        $blk = $m.Value
        $nm = [regex]::Match($blk, '<name>\s*([^<\s]+)\s*</name>')
        $fq = [regex]::Match($blk, '<fqname>\s*([^<\s]+)\s*</fqname>')
        if ($nm.Success -and $fq.Success -and ($Wanted -contains $nm.Groups[1].Value)) {
            $entry = "    <hal format=`"hidl`">`n        <name>$($nm.Groups[1].Value)</name>`n        <transport>hwbinder</transport>`n        <fqname>$($fq.Groups[1].Value)</fqname>`n    </hal>"
            $Selected.Add($entry)
        }
    }
    $Fragment = "<manifest version=`"1.0`" type=`"device`">`n" + ($Selected -join "`n") + "`n</manifest>`n"
    $OutXml = Join-Path $DsMod "system\vendor\etc\vintf\manifest\lge_dualscreen.xml"
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutXml) | Out-Null
    [System.IO.File]::WriteAllText($OutXml, $Fragment, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "Wrote clean VINTF fragment ($($Selected.Count) HALs, fqname-only): $OutXml"
}

# 1. Populate DualScreen Module
foreach ($sub in @("system", "optional_ds_apks", "fonts")) {
    $p = Join-Path $DsMod $sub
    if (Test-Path $p) { Remove-Item -Recurse -Force $p }
}

# Extra vendor deps (libusbhost + Velvet KL)
$ExtraDir = Join-Path $Base "extracted\extra"
$Lib32Dst = Join-Path $DsMod "system\vendor\lib\libusbhost.so"
$Lib64Dst = Join-Path $DsMod "system\vendor\lib64\libusbhost.so"
$KlDst = Join-Path $DsMod "system\vendor\usr\keylayout\Vendor_1004_Product_637a.kl"
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Lib32Dst) | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Lib64Dst) | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $KlDst) | Out-Null
Copy-Item -Force (Join-Path $ExtraDir "libusbhost_32.so") $Lib32Dst
Copy-Item -Force (Join-Path $ExtraDir "libusbhost_64.so") $Lib64Dst
Copy-Item -Force (Join-Path $ExtraDir "Vendor_1004_Product_637a.kl") $KlDst

# Extract Apache-2.0 bridge daemon + IDC + font + DS2DesktopFix RRO from greatluke v0.4
Add-Type -AssemblyName System.IO.Compression.FileSystem
$ShimZip = Join-Path $ExtraDir "lge_ds2_hal_shim-v0.4.zip"
$ShimArc = [System.IO.Compression.ZipFile]::OpenRead($ShimZip)
try {
    $BridgeEntries = @(
        "dualscreen-bridge.dex",
        "fonts/font_lg_smart_ui_number_regular.ttf",
        "system/product/overlay/DS2DesktopFix.apk",
        "system/vendor/usr/idc/Vendor_1004_Product_637a.idc"
    )
    foreach ($be in $BridgeEntries) {
        $entry = $ShimArc.GetEntry($be)
        if ($entry) {
            $dst = Join-Path $DsMod ($be -replace '/', '\')
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dst) | Out-Null
            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $dst, $true)
        }
    }
} finally {
    $ShimArc.Dispose()
}

$DsPrefixes = @(
    "vendor.lge.hardware.dualscreen",
    "vendor.lge.hardware.coverdisplay",
    "vendor.lge.hardware.accessory",
    "vendor.lge.hardware.lpwg",
    "vendor.lge.hardware.display.brightness",
    "vendor.lge.hardware.display.uevent",
    "vendor.lge.hardware.touch",
    "vendor.lge.hardware.usb"
)

$VendorRoot = Join-Path $UnpackDir "vendor"
Get-ChildItem -Path $VendorRoot -Recurse -File | ForEach-Object {
    $name = $_.Name
    $match = $false
    foreach ($pfx in $DsPrefixes) {
        if ($name.StartsWith($pfx)) { $match = $true; break }
    }
    if ($match) {
        $rel = $_.FullName.Substring($UnpackDir.Length + 1)
        Copy-Rel $rel $DsMod ("system\" + $rel) | Out-Null
    }
}

foreach ($sub in @("system\system_ext\lib", "system\system_ext\lib64", "system\system_ext\framework")) {
    $srcDir = Join-Path $UnpackDir $sub
    if (Test-Path $srcDir) {
        Get-ChildItem -Path $srcDir -File | ForEach-Object {
            if ($_.Name.StartsWith("vendor.lge.hardware.dualscreen") -or $_.Name.StartsWith("vendor.lge.hardware.coverdisplay") -or $_.Name.StartsWith("vendor.lge.hardware.accessory")) {
                $rel = $_.FullName.Substring($UnpackDir.Length + 1)
                Copy-Rel $rel $DsMod $rel | Out-Null
            }
        }
    }
}

$OptDsApks = @(
    @("system\system_ext\app\DualScreenFirmware\DualScreenFirmware.apk", "optional_ds_apks\DualScreenFirmware.apk"),
    @("system\system_ext\priv-app\CoverDisplayTools\CoverDisplayTools.apk", "optional_ds_apks\CoverDisplayTools.apk"),
    @("product\priv-app\CoverDisplayHome\CoverDisplayHome.apk", "optional_ds_apks\CoverDisplayHome.apk"),
    @("product\priv-app\LGDSManager\LGDSManager.apk", "optional_ds_apks\LGDSManager.apk"),
    @("product\priv-app\GamePad\GamePad.apk", "optional_ds_apks\GamePad.apk")
)
foreach ($pair in $OptDsApks) { Copy-Rel $pair[0] $DsMod $pair[1] | Out-Null }
Build-VintfFragment

# 2. Populate Exclusives & 3D Sound Module
foreach ($sub in @("system", "reference", "optional_system_signed_apks")) {
    $p = Join-Path $ExMod $sub
    if (Test-Path $p) { Remove-Item -Recurse -Force $p }
}

foreach ($arch in @("lib", "lib64")) {
    Copy-Rel "vendor\$arch\libaise_core.so" $ExMod "system\vendor\$arch\libaise_core.so" | Out-Null
    foreach ($fx in @("libaisound.so", "liblgeffectwrapper.so", "libasphere.so", "libshoebox.so")) {
        Copy-Rel "vendor\$arch\soundfx\$fx" $ExMod "system\vendor\$arch\soundfx\$fx" | Out-Null
    }
    $camDir = Join-Path $UnpackDir "vendor\$arch\camera\components"
    if (Test-Path $camDir) {
        Get-ChildItem -Path $camDir -File | ForEach-Object {
            $rel = $_.FullName.Substring($UnpackDir.Length + 1)
            Copy-Rel $rel $ExMod ("system\" + $rel) | Out-Null
        }
    }
    foreach ($fn in @("lib.com.lge.elvis.so", "com.lge.feature2.swmf.so")) {
        Copy-Rel "vendor\$arch\$fn" $ExMod "system\vendor\$arch\$fn" | Out-Null
    }
}

Copy-Rel "vendor\etc\aisound_tune.xml" $ExMod "system\vendor\etc\aisound_tune.xml" | Out-Null
Copy-Rel "vendor\etc\streamsoundoptimizer_whitelistapps.xml" $ExMod "system\vendor\etc\streamsoundoptimizer_whitelistapps.xml" | Out-Null

foreach ($ref in @("vendor\etc\audio_effects.xml", "vendor\etc\audio_effects.conf", "vendor\etc\mixer_paths.xml")) {
    Copy-Rel $ref $ExMod ("reference\" + (Split-Path -Leaf $ref)) | Out-Null
}

Copy-Rel "system\framework\lge-res\lge-res.apk" $ExMod "optional_system_signed_apks\lge-res.apk" | Out-Null
foreach ($fw in @("audiosphere.jar", "com.lge.sui.jar", "com.lge.camerasolution.jar")) {
    Copy-Rel "system\system_ext\framework\$fw" $ExMod "system\system_ext\framework\$fw" | Out-Null
}

$Perms = @(
    "system\system_ext\etc\permissions\audiosphere.xml",
    "system\system_ext\etc\permissions\com.lge.sui.xml",
    "system\system_ext\etc\permissions\com.lge.camerasolution.xml",
    "system\system_ext\etc\permissions\com.lge.hifirecorder.xml",
    "system\system_ext\etc\permissions\com.lge.lgapps_permissions.xml"
)
foreach ($perm in $Perms) {
    $dst = if ($perm.StartsWith("system\")) { $perm } else { "system\" + $perm }
    Copy-Rel $perm $ExMod $dst | Out-Null
}

$StandaloneApks = @(
    @("system\system_ext\priv-app\LGEqualizerSetting\LGEqualizerSetting.apk", "system\system_ext\app\LGEqualizerSetting\LGEqualizerSetting.apk"),
    @("system\system_ext\priv-app\LGHiFiRecorder\LGHiFiRecorder.apk", "system\system_ext\app\LGHiFiRecorder\LGHiFiRecorder.apk"),
    @("system\system_ext\priv-app\LGMusicController\LGMusicController.apk", "system\system_ext\app\LGMusicController\LGMusicController.apk"),
    @("system\system_ext\priv-app\LGMusicPicker\LGMusicPicker.apk", "system\system_ext\app\LGMusicPicker\LGMusicPicker.apk"),
    @("product\app\LGMusic\LGMusic.apk", "system\product\app\LGMusic\LGMusic.apk"),
    @("product\app\GameLauncher\GameLauncher.apk", "system\product\app\GameLauncher\GameLauncher.apk"),
    @("product\priv-app\LGCameraApp\LGCameraApp.apk", "system\product\app\LGCameraApp\LGCameraApp.apk")
)
foreach ($pair in $StandaloneApks) { Copy-Rel $pair[0] $ExMod $pair[1] | Out-Null }

$SignedApks = @(
    @("product\priv-app\LGPenPrime\LGPenPrime.apk", "optional_system_signed_apks\LGPenPrime.apk"),
    @("product\priv-app\LGGameRecorder\LGGameRecorder.apk", "optional_system_signed_apks\LGGameRecorder.apk"),
    @("system\system_ext\priv-app\GameTools\GameTools.apk", "optional_system_signed_apks\GameTools.apk"),
    @("system\system_ext\priv-app\GameTuner\GameTuner.apk", "optional_system_signed_apks\GameTuner.apk"),
    @("system\system_ext\priv-app\LGCameraSolution\LGCameraSolution.apk", "optional_system_signed_apks\LGCameraSolution.apk"),
    @("system\system_ext\priv-app\com.lge.sui.widget\com.lge.sui.widget.apk", "optional_system_signed_apks\com.lge.sui.widget.apk")
)
foreach ($pair in $SignedApks) { Copy-Rel $pair[0] $ExMod $pair[1] | Out-Null }

# 3. Zip both modules with POSIX forward slashes
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function New-PosixZip($SourceDir, $ZipPath) {
    if (Test-Path $ZipPath) { Remove-Item -Force $ZipPath }
    $zip = [System.IO.Compression.ZipFile]::Open($ZipPath, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        Get-ChildItem -Path $SourceDir -Recurse -File | Sort-Object FullName | ForEach-Object {
            $rel = $_.FullName.Substring($SourceDir.Length + 1) -replace '\\', '/'
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $rel, [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
        }
    } finally {
        $zip.Dispose()
    }
    $mb = [math]::Round((Get-Item $ZipPath).Length / 1MB, 2)
    Write-Host "Built $ZipPath ($mb MB)"
}

New-PosixZip $DsMod (Join-Path $OutDir "lg_velvet_dualscreen_ksu.zip")
New-PosixZip $ExMod (Join-Path $OutDir "lg_velvet_exclusives_ksu.zip")
