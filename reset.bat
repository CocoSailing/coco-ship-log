@echo off
title COCO Ship Log - System Reset
echo ===========================================
echo   COCO Ship Log - Full Reset Utility
echo ===========================================

echo.
echo ⚠️  WARNING: This will permanently delete:
echo   • All locally stored voyage data
echo   • Any cached odometer or draft entries
echo   • The build folder (dist)
echo.
set /p CONFIRM="Type YES to confirm and reset: "

if /I "%CONFIRM%" NEQ "YES" (
  echo Reset cancelled.
  pause
  exit /b
)

echo.
echo Clearing Vite build artifacts...
if exist "dist" rd /s /q "dist"
if exist "node_modules" rd /s /q "node_modules"

echo.
echo Clearing browser localStorage must be done in the browser:
echo   chrome://settings/siteData  (search for 'localhost')
echo Or DevTools -> Application -> Clear Storage -> Clear Site Data
echo.
echo ✅ COCO Ship Log environment reset complete.
pause
