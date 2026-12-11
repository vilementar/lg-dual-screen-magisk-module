$bootPath = "C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu\lineage_boot\boot.img"
$fs = [System.IO.File]::OpenRead($bootPath)
$br = New-Object System.IO.BinaryReader($fs)
$magic = [System.Text.Encoding]::ASCII.GetString($br.ReadBytes(8))
$kernelSize = $br.ReadUInt32()
$kernelAddr = $br.ReadUInt32()
$ramdiskSize = $br.ReadUInt32()
$ramdiskAddr = $br.ReadUInt32()
$secondSize = $br.ReadUInt32()
$secondAddr = $br.ReadUInt32()
$tagsAddr = $br.ReadUInt32()
$pageSize = $br.ReadUInt32()
$headerVer = $br.ReadUInt32()
$osVer = $br.ReadUInt32()
$name = [System.Text.Encoding]::ASCII.GetString($br.ReadBytes(16)).TrimEnd([char]0)
$cmdline = [System.Text.Encoding]::ASCII.GetString($br.ReadBytes(512)).TrimEnd([char]0)

$osMaj = ($osVer -shr 25) -band 0x7F
$osMin = ($osVer -shr 18) -band 0x7F
$osPat = ($osVer -shr 11) -band 0x7F
$patchYear = 2000 + (($osVer -shr 4) -band 0x7F)
$patchMonth = $osVer -band 0xF

Write-Host "Magic: $magic | HeaderVer: $headerVer | PageSize: $pageSize"
Write-Host "KernelSize: $kernelSize | RamdiskSize: $ramdiskSize | SecondSize: $secondSize"
Write-Host "OS: $osMaj.$osMin.$osPat (SecurityPatch: $patchYear-$patchMonth)"
Write-Host "Cmdline: $cmdline"

# Read kernel payload at pageSize offset
$fs.Seek($pageSize, [System.IO.SeekOrigin]::Begin) | Out-Null
$kBytes = $br.ReadBytes($kernelSize)
$fs.Dispose()

$hexMagic = ($kBytes[0..7] | ForEach-Object { $_.ToString("X2") }) -join " "
Write-Host "Kernel first 8 bytes: $hexMagic"

# Check if gzipped (1F 8B) or concatenated gzip/dtb
$outDir = "C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu\lineage_boot\unpacked"
New-Item -ItemType Directory -Force -Path $outDir | Out-Null

# Find gzip magic 1F 8B 08 in first 64 bytes or check ARM64 Image magic (MZ / 4D 5A or ARM64 magic at 0x38 = 41 52 4D 64)
if ($kBytes[0] -eq 0x1F -and $kBytes[1] -eq 0x8B) {
    Write-Host "Kernel is gzip-compressed! Decompressing..."
    $ms = New-Object System.IO.MemoryStream(, $kBytes)
    $gz = New-Object System.IO.Compression.GzipStream($ms, [System.IO.Compression.CompressionMode]::Decompress)
    $outMs = New-Object System.IO.MemoryStream
    $buf = New-Object byte[] 65536
    while (($read = $gz.Read($buf, 0, $buf.Length)) -gt 0) {
        $outMs.Write($buf, 0, $read)
    }
    $raw = $outMs.ToArray()
    Write-Host "Decompressed kernel size: $($raw.Length) bytes"
    [System.IO.File]::WriteAllBytes("$outDir\Image", $raw)
} else {
    Write-Host "Kernel is NOT gzip at offset 0 (could be LZ4 or raw Image)."
    [System.IO.File]::WriteAllBytes("$outDir\kernel_raw", $kBytes)
    $raw = $kBytes
}

$ascii = [System.Text.Encoding]::ASCII.GetString($raw)
foreach ($pat in @("Linux version [^\x00\n]+", "lge_usb_ds3", "ds_dp_config", "DP handler not ready", "ds2_hal_ready", "KernelSU", "ksu_")) {
    $m = [regex]::Matches($ascii, $pat)
    Write-Host "Pattern '$pat' matches: $($m.Count)"
    if ($m.Count -gt 0) {
        $m | Select-Object -First 3 | ForEach-Object { Write-Host "  -> $($_.Value)" }
    }
}
