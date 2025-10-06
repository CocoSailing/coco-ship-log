@echo off
echo ===========================================
echo   COCO Ship Log - Local Development Server
echo ===========================================

echo.
echo Checking dependencies...
call npm install

echo.
echo Starting development server...
start "" http://localhost:5173
call npm run dev

pause
