@echo off
echo ===========================================
echo   COCO Ship Log - Build and Deploy to USB / Local Folder
echo ===========================================

set /p DEST="Enter target folder path (e.g. E:\COCO_LOGBOOK): "
if "%DEST%"=="" (
  echo No destination specified. Exiting.
  pause
  exit /b
)

npm -v >nul 2>&1
if %errorlevel% neq 0 (
  echo ERROR: Node.js and npm must be installed.
  pause
  exit /b
)

echo.
echo Building the latest version...
call npm install
call npm run build

if not exist "dist" (
  echo ERROR: Build failed or dist folder missing.
  pause
  exit /b
)

echo.
echo Copying build to %DEST% ...
xcopy "dist" "%DEST%" /E /H /Y

if %errorlevel% neq 0 (
  echo ❌ Error occurred during copy.
) else (
  echo ✅ Deployment complete!
  echo Files have been copied to: %DEST%
  echo You can open index.html from the target folder to view offline.
)

pause
