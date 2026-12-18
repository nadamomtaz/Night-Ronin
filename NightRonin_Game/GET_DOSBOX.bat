@echo off
rem One-time setup for the developer: downloads portable DOSBox Staging into the DOSBox folder.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0GET_DOSBOX.ps1"
echo.
if exist "DOSBox\dosbox.exe" (echo OK: DOSBox is installed. Run PLAY.bat) else (echo DOSBox is still missing.)
pause
