$ErrorActionPreference = "Stop"

$Base = "C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu"
$DsMod = Join-Path $Base "lg_velvet_dualscreen_ksu"
$ExMod = Join-Path $Base "lg_velvet_exclusives_ksu"
$AioMod = Join-Path $Base "lg_velvet_aio_ksu"
$MediaTar = Join-Path $Base "extracted\extra\velvet_media.tar.gz"
$MediaUnpack = Join-Path $Base "extracted\media_rootfs"
$OutDir = Join-Path $Base "dist"

foreach ($sub in @("system", "fonts", "reference", "optional_system_signed_apks")) {
    $p = Join-Path $AioMod $sub
    if (Test-Path $p) { Remove-Item -Recurse -Force $p }
}
$DexDst = Join-Path $AioMod "dualscreen-bridge.dex"
if (Test-Path $DexDst) { Remove-Item -Force $DexDst }

# 1. Kopiuj zawartość z modułu DualScreen
Copy-Item -Recurse -Force (Join-Path $DsMod "system") (Join-Path $AioMod "system")
Copy-Item -Recurse -Force (Join-Path $DsMod "fonts") (Join-Path $AioMod "fonts")
Copy-Item -Force (Join-Path $DsMod "dualscreen-bridge.dex") $DexDst
Copy-Item -Force (Join-Path $AioMod "fonts\font_lg_smart_ui_number_regular.ttf") (Join-Path $AioMod "fonts\font_lg_smart_ui_num00_regular.ttf")
# Ustaw ścieżkę czcionki zegara okładki na nasz ID modułu (lg_velvet_aio_ksu, dokładna długość 76 B) + przelicz sumy DEX
[byte[]]$dexBytes = [System.IO.File]::ReadAllBytes($DexDst)
$oldFontBytes = [System.Text.Encoding]::ASCII.GetBytes("/data/adb/modules/lge_ds2_hal_shim/fonts/font_lg_smart_ui_number_regular.ttf")
$newFontBytes = [System.Text.Encoding]::ASCII.GetBytes("/data/adb/modules/lg_velvet_aio_ksu/fonts/font_lg_smart_ui_num00_regular.ttf")
for ($i = 0; $i -le $dexBytes.Length - $oldFontBytes.Length; $i++) {
    $m = $true
    for ($j = 0; $j -lt $oldFontBytes.Length; $j++) { if ($dexBytes[$i + $j] -ne $oldFontBytes[$j]) { $m = $false; break } }
    if ($m) { [Array]::Copy($newFontBytes, 0, $dexBytes, $i, $newFontBytes.Length); break }
}
$sha1 = [System.Security.Cryptography.SHA1]::Create()
$sig = $sha1.ComputeHash($dexBytes, 32, $dexBytes.Length - 32)
[Array]::Copy($sig, 0, $dexBytes, 12, 20)
[uint32]$s1 = 1; [uint32]$s2 = 0
for ($i = 12; $i -lt $dexBytes.Length; $i++) { $s1 = ($s1 + $dexBytes[$i]) % 65521; $s2 = ($s2 + $s1) % 65521 }
[Array]::Copy([BitConverter]::GetBytes([uint32](($s2 -shl 16) -bor $s1)), 0, $dexBytes, 8, 4)
[System.IO.File]::WriteAllBytes($DexDst, $dexBytes)
$OptDst = Join-Path $AioMod "optional_system_signed_apks"
New-Item -ItemType Directory -Force -Path $OptDst | Out-Null
Get-ChildItem (Join-Path $DsMod "optional_ds_apks") -File | ForEach-Object {
    Copy-Item -Force $_.FullName (Join-Path $OptDst $_.Name)
}

# 2. Kopiuj zawartość z modułu Exclusives & 3D Sound
function Merge-Tree($SrcDir, $DstDir) {
    Get-ChildItem -Path $SrcDir -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($SrcDir.Length + 1)
        $target = Join-Path $DstDir $rel
        $tdir = Split-Path -Parent $target
        if (!(Test-Path $tdir)) { New-Item -ItemType Directory -Force -Path $tdir | Out-Null }
        Copy-Item -Force $_.FullName $target
    }
}

Merge-Tree (Join-Path $ExMod "system") (Join-Path $AioMod "system")
Merge-Tree (Join-Path $ExMod "reference") (Join-Path $AioMod "reference")
Get-ChildItem (Join-Path $ExMod "optional_system_signed_apks") -File | ForEach-Object {
    Copy-Item -Force $_.FullName (Join-Path $OptDst $_.Name)
}

# Usuń lge-res z aktywnego /system/framework (ma sharedUserId=android.uid.system i psuje klucze ROM-u!)
$badLgeRes = Join-Path $AioMod "system\framework\lge-res"
if (Test-Path $badLgeRes) { Remove-Item -Recurse -Force $badLgeRes }
Copy-Item -Force (Join-Path $ExMod "optional_system_signed_apks\lge-res.apk") (Join-Path $OptDst "lge-res.apk") -ErrorAction SilentlyContinue

# 3. Rozpakuj natywne liby arm64 z LGCameraApp.apk do system/product/app/LGCameraApp/lib/arm64/
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$CamApk = Join-Path $AioMod "system\product\app\LGCameraApp\LGCameraApp.apk"
if (Test-Path $CamApk) {
    $camLibDst = Join-Path $AioMod "system\product\app\LGCameraApp\lib\arm64"
    New-Item -ItemType Directory -Force -Path $camLibDst | Out-Null
    $arc = [System.IO.Compression.ZipFile]::OpenRead($CamApk)
    try {
        $arc.Entries | Where-Object { $_.FullName -like "lib/arm64-v8a/*.so" } | ForEach-Object {
            $outFile = Join-Path $camLibDst (Split-Path -Leaf $_.FullName)
            [System.IO.Compression.ZipFileExtensions]::ExtractToFile($_, $outFile, $true)
        }
    } finally {
        $arc.Dispose()
    }
    Write-Host "Extracted LGCameraApp arm64 native libs"
}

# 4. Rozpakuj dzwonki/audio i czcionki LG Velvet (/product/media/audio, /product/fonts, /product/etc/fonts_lge.xml)
if (Test-Path $MediaTar) {
    if (Test-Path $MediaUnpack) { Remove-Item -Recurse -Force $MediaUnpack }
    New-Item -ItemType Directory -Force -Path $MediaUnpack | Out-Null
    & tar -xzf $MediaTar --exclude="product/media/audio/alarms/*" -C $MediaUnpack
    if ($LASTEXITCODE -ne 0) { throw "Failed to unpack velvet_media.tar.gz" }
    $prodMedia = Join-Path $MediaUnpack "product"
    if (Test-Path $prodMedia) {
        Merge-Tree $prodMedia (Join-Path $AioMod "system\product")
        Write-Host "Merged LG Velvet ringtones & fonts into system/product"
    }
}

# 5. Zbuduj jeden wspólny ZIP z POSIX '/'
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$OutZip = Join-Path $OutDir "lg_velvet_aio_ksu.zip"
if (Test-Path $OutZip) { Remove-Item -Force $OutZip }
$zip = [System.IO.Compression.ZipFile]::Open($OutZip, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    Get-ChildItem -Path $AioMod -Recurse -File | Sort-Object FullName | ForEach-Object {
        $rel = $_.FullName.Substring($AioMod.Length + 1) -replace '\\', '/'
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $rel, [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
    }
} finally {
    $zip.Dispose()
}
$mb = [math]::Round((Get-Item $OutZip).Length / 1MB, 2)
Write-Host "Built AIO module: $OutZip ($mb MB)"
