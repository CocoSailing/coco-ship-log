@echo off
echo ===========================================
echo   COCO Ship Log - Local Preview (Offline)
echo ===========================================

echo.
echo Checking dependencies...
call npm install

echo.
echo Launching local preview server...
start "" http://localhost:4173
call npm run preview

pause
