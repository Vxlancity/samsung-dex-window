# Startet scrcpy mit einem virtuellen Bildschirm und dann DeX darauf.
param([string]$Display = '1920x1080/160')

$ErrorActionPreference = 'Continue'
$root = $PSScriptRoot
$scDir = Join-Path $root 'tools\scrcpy-win64-v5.1'
$scrcpy = Join-Path $scDir 'scrcpy.exe'
$adb = Join-Path $scDir 'adb.exe'

$component = 'com.sec.android.app.launcher/com.honeyspace.dexservice.SecondaryLauncher'
$outLog = Join-Path $env:TEMP 'dex-scrcpy-out.txt'
$errLog = Join-Path $env:TEMP 'dex-scrcpy-err.txt'

$env:ADB = $adb

# adb-Server sicher starten (auch bei altem Server im Hintergrund).
& $adb start-server 2>$null | Out-Null

# Alte Fenster schliessen, sonst gibt es zwei Bildschirme.
Get-Process scrcpy -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Milliseconds 500

Remove-Item $outLog, $errLog -Force -ErrorAction SilentlyContinue

$proc = Start-Process -FilePath $scrcpy `
    -ArgumentList "--new-display=$Display", '--keep-active', '--window-title=DeX' `
    -PassThru -RedirectStandardOutput $outLog -RedirectStandardError $errLog

# Bildschirm-ID aus dem scrcpy-Log lesen.
$id = $null
for ($i = 0; $i -lt 40; $i++) {
    Start-Sleep -Milliseconds 500
    if ($proc.HasExited) { break }
    if (Test-Path $outLog) {
        $hit = Select-String -Path $outLog -Pattern 'New display:.*id=(\d+)' -ErrorAction SilentlyContinue |
               Select-Object -Last 1
        if ($hit) { $id = $hit.Matches[0].Groups[1].Value; break }
    }
}

if ($id) {
    # Dem neuen Bildschirm Zeit geben, dann DeX dort starten.
    Start-Sleep -Milliseconds 2500
    & $adb shell "am start --display $id -n $component" | Out-Null

    # Zweiter Versuch, falls der erste zu frueh war.
    Start-Sleep -Milliseconds 1500
    $vis = (& $adb shell "dumpsys activity activities | grep -c 'SecondaryLauncher.*visible=true'" 2>$null) -join ''
    if ($vis.Trim() -eq '0') {
        & $adb shell "am start --display $id -n $component" | Out-Null
    }
    Write-Host "DeX gestartet auf Bildschirm $id."
} else {
    Write-Host 'Hinweis: Bildschirm-ID nicht gefunden. DeX-Fenster laeuft ohne DeX-Start.'
}

Write-Host 'DeX-Fenster laeuft. Schliessen beendet DeX.'
