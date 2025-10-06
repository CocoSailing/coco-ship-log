@echo off
title COCO Ship Log - Diagnostic and Repair Utility
echo ===========================================
echo   COCO Ship Log - System Diagnostic & Repair
echo ===========================================

echo.
echo Checking system requirements...

where node >nul 2>nul
if %errorlevel% neq 0 (
  echo ❌ Node.js not found.
  echo Please install Node.js v18+ from https://nodejs.org/en/download/
  pause
  exit /b
) else (
  for /f "tokens=*" %%A in ('node -v') do set NODE_VERSION=%%A
  echo ✅ Node.js detected: %NODE_VERSION%
)

where npm >nul 2>nul
if %errorlevel% neq 0 (
  echo ❌ npm not found.
  echo Please ensure Node.js installation includes npm.
  pause
  exit /b
) else (
  for /f "tokens=*" %%A in ('npm -v') do set NPM_VERSION=%%A
  echo ✅ npm detected: %NPM_VERSION%
)

where git >nul 2>nul
if %errorlevel% neq 0 (
  echo ❌ Git not found.
  echo Please install Git from https://git-scm.com/download/win
  pause
  exit /b
) else (
  for /f "tokens=*" %%A in ('git --version') do set GIT_VERSION=%%A
  echo ✅ Git detected: %GIT_VERSION%
)

echo.
echo Verifying project integrity...

if not exist package.json (
  echo ❌ ERROR: package.json not found.
  echo Please ensure you're in the COCO Ship Log root folder.
  pause
  exit /b
)

if not exist src (
  echo ❌ ERROR: src folder not found.
  pause
  exit /b
)

echo.
echo 🧹 Cleaning old dependencies and caches...

if exist node_modules (
  echo Removing node_modules ...
  rd /s /q node_modules
)
if exist package-lock.json (
  echo Removing package-lock.json ...
  del /f /q package-lock.json
)

echo Clearing npm cache...
npm cache clean --force >nul 2>nul

echo.
echo 📦 Reinstalling dependencies...
call npm install

if %errorlevel% neq 0 (
  echo ❌ npm install failed. Check your connection or Node version.
  pause
  exit /b
)

echo.
echo 🧪 Running Tailwind and Vite integrity check...
if exist src\index.css (
  findstr /C:"@tailwind base;" src\index.css >nul || (
    echo ❌ index.css missing Tailwind directives. Running repair...
    call repair-css.bat
    exit /b
  )
)

echo.
echo ✅ All systems operational.
echo.
echo Starting development server...
start "" http://localhost:5173
call npm run dev

pause
