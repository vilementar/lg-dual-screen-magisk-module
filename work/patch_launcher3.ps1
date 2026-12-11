$ErrorActionPreference = 'Stop'
$base = 'C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu'
$tools = "$base\tools"
$work = "$base\work\l3_work"
$origApk = "$base\reference\lge_ds2_hal_shim_v04\system\system_ext\priv-app\Launcher3QuickStep\Launcher3QuickStep.apk"
New-Item -ItemType Directory -Force $work | Out-Null

$env:JAVA_HOME = "$tools\jdk17"
$zipalign = "$tools\build-tools\zipalign.exe"
$apksigner = "$tools\build-tools\apksigner.bat"
$dexdump = (Get-ChildItem $tools -Recurse -Filter 'dexdump.exe').FullName | Select-Object -First 1

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

# 1. Extract classes2.dex cleanly
$z = [System.IO.Compression.ZipFile]::OpenRead($origApk)
$e2 = $z.GetEntry('classes2.dex')
$dexPath = "$work\classes2.dex"
[System.IO.Compression.ZipFileExtensions]::ExtractToFile($e2, $dexPath, $true)
$z.Dispose()

# 2. Patch OverviewComponentObserver.getSecondaryHomeIntent() & TaskbarManagerImpl.isTaskbarEnabled()
[byte[]]$dex = [System.IO.File]::ReadAllBytes($dexPath)
$expected = [byte[]]@(
  0x54,0x31,0xd7,0x27, 0x6e,0x10,0x18,0x02,0x01,0x00, 0x0c,0x01,
  0x6e,0x20,0x56,0x02,0x10,0x00, 0x0c,0x00,
  0x5b,0x30,0xde,0x27,
  0x54,0x30,0xd7,0x27
)
for ($i = 0; $i -lt $expected.Length; $i++) {
  if ($dex[0x3af616 + $i] -ne $expected[$i]) {
    throw ("Unexpected byte at 0x{0:x}: got 0x{1:x2}, expected 0x{2:x2}" -f (0x3af616 + $i), $dex[0x3af616 + $i], $expected[$i])
  }
}
# NOP 0009..0012 (20 bytes)
for ($i = 0; $i -lt 20; $i++) { $dex[0x3af616 + $i] = 0x00 }
# Replace 0015 (iget-object v0, mContext) with goto 0049 (0x28, 0x34) + nop (0x00, 0x00)
$dex[0x3af62e] = 0x28
$dex[0x3af62f] = 0x34
$dex[0x3af630] = 0x00
$dex[0x3af631] = 0x00

# 2b. TaskbarManagerImpl.isTaskbarEnabled(int displayId, DeviceProfile dp): return false when displayId != 0
$tmExp = [byte[]]@(
  0x6e,0x20,0x76,0x20,0x54,0x00, 0x0c,0x06, 0x53,0x60,0x61,0x0d,
  0x18,0x02,0x00,0x00,0x00,0x00,0x20,0x00,0x00,0x00
)
for ($i = 0; $i -lt $tmExp.Length; $i++) {
  if ($dex[0x2ee644 + $i] -ne $tmExp[$i]) {
    throw ("Unexpected byte in isTaskbarEnabled at 0x{0:x}: got 0x{1:x2}" -f (0x2ee644 + $i), $dex[0x2ee644 + $i])
  }
}
$origBody = New-Object byte[] 44
[Array]::Copy($dex, 0x2ee644, $origBody, 0, 44)
$hdr = [byte[]]@(0x38,0x05,0x04,0x00, 0x12,0x04, 0x0f,0x04)
$tail = [byte[]]@(0xdf,0x04,0x06,0x01, 0x0f,0x04, 0x00,0x00, 0x00,0x00, 0x00,0x00)
[Array]::Copy($hdr, 0, $dex, 0x2ee644, 8)
[Array]::Copy($origBody, 0, $dex, 0x2ee644 + 8, 44)
[Array]::Copy($tail, 0, $dex, 0x2ee644 + 52, 12)

# 3. Recompute SHA-1 (offset 12..31) and Adler32 (offset 8..11)
$sha1 = [System.Security.Cryptography.SHA1]::Create()
$sig = $sha1.ComputeHash($dex, 32, $dex.Length - 32)
[Array]::Copy($sig, 0, $dex, 12, 20)

[uint32]$a = 1
[uint32]$b = 0
$mod = [uint32]65521
for ($i = 12; $i -lt $dex.Length; $i++) {
  $a = ($a + $dex[$i]) % $mod
  $b = ($b + $a) % $mod
}
[uint32]$adler = ($b -shl 16) -bor $a
$adlerBytes = [BitConverter]::GetBytes($adler)
[Array]::Copy($adlerBytes, 0, $dex, 8, 4)

$patchedDex = "$work\classes2_patched.dex"
[System.IO.File]::WriteAllBytes($patchedDex, $dex)

# 4. Verify with dexdump
$dump = & $dexdump -d $patchedDex | Select-String -Pattern '\[3af5f4\]|\[2ee634\]' -Context 0,32
$dump | Out-String | Write-Output

# 5. Rebuild unsigned APK preserving compression (STORED for .dex, resources.arsc, .so)
$unsignedApk = "$work\Launcher3QuickStep_unsigned.apk"
$alignedApk = "$work\Launcher3QuickStep_aligned.apk"
$signedApk = "$work\Launcher3QuickStep_patched.apk"
Remove-Item $unsignedApk,$alignedApk,$signedApk -Force -ErrorAction SilentlyContinue

$zin = [System.IO.Compression.ZipFile]::OpenRead($origApk)
$fsOut = [System.IO.File]::Create($unsignedApk)
$zout = New-Object System.IO.Compression.ZipArchive($fsOut, [System.IO.Compression.ZipArchiveMode]::Create)
foreach ($entry in $zin.Entries) {
  $name = $entry.FullName
  if ($name -match '^META-INF/(MANIFEST\.MF|.*\.(SF|RSA|DSA|EC))$') { continue }
  $isStored = ($entry.CompressedLength -eq $entry.Length) -or ($name -match '(\.dex$|^resources\.arsc$|\.so$)')
  $level = if ($isStored) { [System.IO.Compression.CompressionLevel]::NoCompression } else { [System.IO.Compression.CompressionLevel]::Optimal }
  $newEntry = $zout.CreateEntry($name, $level)
  $outStream = $newEntry.Open()
  if ($name -eq 'classes2.dex') {
    $outStream.Write($dex, 0, $dex.Length)
  } else {
    $inStream = $entry.Open()
    $inStream.CopyTo($outStream)
    $inStream.Dispose()
  }
  $outStream.Dispose()
}
$zout.Dispose()
$fsOut.Dispose()
$zin.Dispose()

& $zipalign -p -f 4 $unsignedApk $alignedApk
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }
$ks = "$base\work\cdh.jks"
& cmd /c "`"$apksigner`" sign --ks `"$ks`" --ks-pass pass:android --key-pass pass:android --v2-signing-enabled true --v3-signing-enabled true --out `"$signedApk`" `"$alignedApk`""
if ($LASTEXITCODE -ne 0) { throw "apksigner failed" }
Get-Item $signedApk | Select-Object Name,Length
