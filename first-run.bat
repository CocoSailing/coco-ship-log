@echo off
title COCO Ship Log - First Run Setup
echo ===========================================
echo   Welcome to the COCO Ship Log Setup
echo ===========================================

echo.
echo Checking system requirements...

where node >nul 2>nul
if %errorlevel% neq 0 (
  echo ⚠️  Node.js not found.
  echo Please install Node.js v18+ from: https://nodejs.org/en/download/
  pause
  exit /b
) else (
  echo ✅ Node.js detected.
)

where git >nul 2>nul
if %errorlevel% neq 0 (
  echo ⚠️  Git is not installed.
  echo Please install Git from: https://git-scm.com/download/win
  pause
  exit /b
) else (
  echo ✅ Git detected.
)

echo.
echo Installing dependencies...
call npm install
if %errorlevel% neq 0 (
  echo ❌ npm install failed. Check your internet connection and try again.
  pause
  exit /b
)

echo.
echo ✅ Setup complete!
echo You can now run:
echo   - start-shiplog.bat
echo   - build-shiplog.bat
echo   - deploy-github-auto.bat
echo   - deploy-usb-auto.bat
echo Welcome aboard, Captain Brian!
echo Fair winds and following seas 🌊
pause
