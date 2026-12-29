@echo off
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Restore_Windows_Cursor.ps1"
if errorlevel 1 (
  echo.
  echo Restore failed. Please take a screenshot of the error and contact the seller.
) else (
  echo.
  echo Restore complete.
)
echo.
pause
