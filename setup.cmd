@echo off
rem Laedt scrcpy 5.1 nach tools\. Einmal ausfuehren.
setlocal
cd /d "%~dp0"

set "VER=5.1"
set "DIR=%~dp0tools\scrcpy-win64-v%VER%"
set "ZIP=%~dp0tools\scrcpy.zip"
set "URL=https://github.com/Genymobile/scrcpy/releases/download/v%VER%/scrcpy-win64-v%VER%.zip"

if exist "%DIR%\scrcpy.exe" (
    echo scrcpy ist schon da: %DIR%
    pause
    exit /b 0
)

if not exist "%~dp0tools" mkdir "%~dp0tools"

echo Lade scrcpy %VER% ...
curl -L --fail -o "%ZIP%" "%URL%"
if errorlevel 1 goto fail

echo Entpacke ...
tar -xf "%ZIP%" -C "%~dp0tools"
if errorlevel 1 goto fail

del /q "%ZIP%"

if exist "%DIR%\scrcpy.exe" (
    echo Fertig. scrcpy liegt in %DIR%
    pause
    exit /b 0
)

:fail
echo.
echo FEHLER: Download oder Entpacken hat nicht geklappt.
echo Bitte scrcpy %VER% von Hand laden und nach tools\ entpacken:
echo %URL%
pause
exit /b 1
