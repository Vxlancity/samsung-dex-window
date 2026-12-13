@echo off
rem Samsung DeX am PC starten (USB-Kabel).
rem DeX laeuft auf einem eigenen Bildschirm, nicht als Spiegel des Telefons.
rem Aufruf:  dex.cmd                 (1920x1080)
rem          dex.cmd 2560x1440/200   (eigene Aufloesung / DPI)
rem          dex.cmd stop            (beenden)
rem          dex.cmd status          (Status zeigen)
setlocal
cd /d "%~dp0"

set "SC=%~dp0tools\scrcpy-win64-v5.1"
set "ADBEXE=%SC%\adb.exe"
set "ADB=%ADBEXE%"
set "PATH=%SC%;%PATH%"

if /i "%~1"=="stop" goto stop
if /i "%~1"=="status" goto status

set "DISP=%~1"
if "%DISP%"=="" set "DISP=1920x1080/160"

if not exist "%SC%\scrcpy.exe" (
    echo FEHLER: scrcpy fehlt. Bitte zuerst setup.cmd ausfuehren.
    pause
    exit /b 1
)

"%ADBEXE%" start-server >nul 2>&1
"%ADBEXE%" get-state >nul 2>&1
if errorlevel 1 (
    rem Oft laeuft ein alter adb-Server. Einmal neu starten und nochmal pruefen.
    "%ADBEXE%" kill-server >nul 2>&1
    "%ADBEXE%" start-server >nul 2>&1
    "%ADBEXE%" get-state >nul 2>&1
    if errorlevel 1 (
        echo FEHLER: kein Telefon ueber adb gefunden.
        echo Kabel stecken und USB-Debugging am Telefon einschalten.
        pause
        exit /b 1
    )
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0dex-start.ps1" -Display "%DISP%"

exit /b 0

:stop
taskkill /IM scrcpy.exe /F >nul 2>&1
echo DeX beendet.
pause
exit /b 0

:status
"%ADBEXE%" devices
"%ADBEXE%" shell "dumpsys activity activities | grep -c SecondaryLauncher"
pause
exit /b 0
