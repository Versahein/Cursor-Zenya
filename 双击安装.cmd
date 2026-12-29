@echo off
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install_Zenya_Cursor.ps1"
if errorlevel 1 (
  echo.
  echo Installation failed. Please take a screenshot of the error and contact the seller.
) else (
  echo.
  echo Installation complete. Your Zenya cursor is now active.
)
echo.
pause
