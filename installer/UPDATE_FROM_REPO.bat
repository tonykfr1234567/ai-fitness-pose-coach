@echo off
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0INSTALL_FROM_REPO.ps1" --update
if errorlevel 1 (
  echo.
  echo [FAIL] 更新失敗 / Update failed.
  pause
  exit /b 1
)
echo.
echo [PASS] 更新檢查完成！/ Update check completed.
pause
