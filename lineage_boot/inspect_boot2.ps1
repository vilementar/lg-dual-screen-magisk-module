$bootPath = "C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu\lineage_boot\boot.img"
$fs = [System.IO.File]::OpenRead($bootPath)
$br = New-Object System.IO.BinaryReader($fs)
$fs.Seek(1632, [System.IO.SeekOrigin]::Begin) | Out-Null
$recoveryDtboSize = $br.ReadUInt32()
$recoveryDtboOffset = $br.ReadUInt64()
$headerSize = $br.ReadUInt32()
$dtbSize = $br.ReadUInt32()
$dtbAddr = $br.ReadUInt64()
Write-Host "HeaderSize: $headerSize | DTB Size: $dtbSize | DTB Addr: 0x$($dtbAddr.ToString('X'))"
$fs.Dispose()

$imgPath = "C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu\lineage_boot\unpacked\kernel_raw"
$bytes = [System.IO.File]::ReadAllBytes($imgPath)
# Search for IKCFG_ST magic: 49 4B 43 46 47 5F 53 54
$pat = [System.Text.Encoding]::ASCII.GetBytes("IKCFG_ST")
$idx = -1
for ($i = 0; $i -le $bytes.Length - 8; $i++) {
    if ($bytes[$i] -eq $pat[0] -and $bytes[$i+1] -eq $pat[1] -and $bytes[$i+2] -eq $pat[2] -and $bytes[$i+3] -eq $pat[3] -and
        $bytes[$i+4] -eq $pat[4] -and $bytes[$i+5] -eq $pat[5] -and $bytes[$i+6] -eq $pat[6] -and $bytes[$i+7] -eq $pat[7]) {
        $idx = $i + 8
        break
    }
}
if ($idx -gt 0) {
    Write-Host "Found IKCFG_ST at $idx! Extracting .config..."
    $gzLen = [Math]::Min(150000, $bytes.Length - $idx)
    $slice = New-Object byte[] $gzLen
    [Array]::Copy($bytes, $idx, $slice, 0, $gzLen)
    $ms = New-Object System.IO.MemoryStream(, $slice)
    $gz = New-Object System.IO.Compression.GzipStream($ms, [System.IO.Compression.CompressionMode]::Decompress)
    $sr = New-Object System.IO.StreamReader($gz)
    $cfg = $sr.ReadToEnd()
    [System.IO.File]::WriteAllText("C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu\lineage_boot\unpacked\lineage_kernel.config", $cfg)
    Write-Host "Saved config ($($cfg.Length) chars)"
    ($cfg -split "`n") | Where-Object { $_ -match "LGE_DUAL|DS_DIRECT|LATTICE|ICE40|KPROBES|KALLSYMS|OVERLAY_FS|MODULES=|LTO|CC_VERSION" } | ForEach-Object { Write-Host $_ }
} else {
    Write-Host "IKCFG_ST not found"
}
