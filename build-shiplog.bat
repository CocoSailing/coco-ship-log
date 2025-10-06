@echo off
echo ===========================================
echo   COCO Ship Log - Production Build Script
echo ===========================================

echo.
echo Installing dependencies...
call npm install

echo.
echo Building optimized production site...
call npm run build

echo.
echo Build complete!
echo Your production files are located in the "dist" folder.
REM start "" explorer "%cd%\dist"

pause
