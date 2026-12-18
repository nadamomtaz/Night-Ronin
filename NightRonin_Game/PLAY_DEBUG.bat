@echo off
rem Opens DOSBox at the C:\ prompt (game folder listed) and stays open, so any error stays visible.
cd /d "%~dp0"
if not exist "DOSBox\dosbox.exe" (
  echo DOSBox\dosbox.exe not found.
  pause
  exit /b 1
)
"DOSBox\dosbox.exe" -conf "%~dp0debug.conf"
pause
