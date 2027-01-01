@echo off
chcp 65001 >nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0INSTALL_FROM_REPO.ps1" --install %*
if errorlevel 1 (
  echo.
  echo [FAIL] AI Fitness Pose Coach v2 啟動或環境安裝失敗 / Setup failed.
  pause
  exit /b 1
)
