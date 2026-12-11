$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Fyfyg\.gemini\antigravity\scratch\lg-velvet-ksu'
$tools = "$root\tools"
$work = "$root\work"
$proj = "$work\ds2pill"
$build = "$proj\build"

$aapt2 = "$tools\build-tools\aapt2.exe"
$javac = "$tools\jdk17\bin\javac.exe"
$d8 = "$tools\build-tools\d8.bat"
$zipalign = "$tools\build-tools\zipalign.exe"
$apksigner = "$tools\build-tools\apksigner.bat"
$androidJar = "$tools\android-34.jar"
$ks = "$work\cdh.jks"

$env:JAVA_HOME = "$tools\jdk17"
$env:PATH = "$tools\jdk17\bin;$env:PATH"

Remove-Item $build -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path "$build\compiled","$build\gen","$build\cls","$build\dex","$build\apk" | Out-Null

# 1. Compile resources with aapt2
& $aapt2 compile --dir "$proj\res" -o "$build\res.zip"
if ($LASTEXITCODE -ne 0) { throw "aapt2 compile failed" }

# 2. Link resources -> base APK + R.java
& $aapt2 link -I $androidJar --manifest "$proj\AndroidManifest.xml" --java "$build\gen" -o "$build\base.apk" "$build\res.zip"
if ($LASTEXITCODE -ne 0) { throw "aapt2 link failed" }

# 3. Compile Java sources
$javaFiles = @(Get-ChildItem "$proj\src","$build\gen" -Recurse -Filter '*.java' | ForEach-Object { $_.FullName })
& $javac -encoding UTF-8 -source 8 -target 8 -bootclasspath $androidJar -d "$build\cls" $javaFiles
if ($LASTEXITCODE -ne 0) { throw "javac failed" }

# 4. DEX with d8
$clsFiles = Get-ChildItem "$build\cls" -Recurse -Filter '*.class' | ForEach-Object { "`"$($_.FullName)`"" }
& cmd /c "`"$d8`" --min-api 29 --output `"$build\dex`" $($clsFiles -join ' ')"
if ($LASTEXITCODE -ne 0) { throw "d8 failed" }

# 5. Merge base.apk + classes.dex
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
Copy-Item "$build\base.apk" "$build\unsigned.apk"
$zip = [System.IO.Compression.ZipFile]::Open("$build\unsigned.apk", [System.IO.Compression.ZipArchiveMode]::Update)
[System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, "$build\dex\classes.dex", "classes.dex", [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
$zip.Dispose()

# 6. Zipalign + Sign with cdh.jks
& $zipalign -f 4 "$build\unsigned.apk" "$build\aligned.apk"
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }
$outApk = "$work\DS2Pill.apk"
& cmd /c "`"$apksigner`" sign --ks `"$ks`" --ks-pass pass:android --key-pass pass:android --min-sdk-version 29 --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --out `"$outApk`" `"$build\aligned.apk`""
if ($LASTEXITCODE -ne 0) { throw "apksigner failed" }

Get-Item $outApk | Select-Object Name, Length
