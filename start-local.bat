@echo off
setlocal
cd /d "%~dp0"
echo.
echo Starting the local Christmas tree preview...
echo.
where powershell.exe >nul 2>nul
if not errorlevel 1 (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
) else (
  pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0serve.ps1"
)
echo.
echo Preview stopped. Press any key to close this window.
pause >nul
