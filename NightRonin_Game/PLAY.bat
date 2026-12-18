@echo off
cd /d "%~dp0"
if not exist "DOSBox\dosbox.exe" (
  echo DOSBox\dosbox.exe not found.
  echo Run GET_DOSBOX.bat once, or extract DOSBox so dosbox.exe is directly inside the DOSBox folder.
  pause
  exit /b 1
)
start "" "DOSBox\dosbox.exe" -conf "%~dp0dosbox.conf"
