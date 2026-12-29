@echo off
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Restore_Default_Windows_Cursor.ps1"
if errorlevel 1 (
  echo.
  echo Failed to restore Windows default cursors. Please take a screenshot of the error.
) else (
  echo.
  echo Windows default cursor settings restored.
)
echo.
pause
