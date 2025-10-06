@echo off
echo ===========================================
echo   COCO Ship Log - Auto Deploy to USB
echo ===========================================

for /f "tokens=2 delims==" %%I in ('wmic logicaldisk where "drivetype=2" get deviceid /value ^| find ":"') do (
    set DRIVE=%%I
    goto :found
)

:found
if "%DRIVE%"=="" (
    echo ❌ No USB drive detected.
    echo Please insert a removable drive and try again.
    pause
    exit /b
)

set DEST=%DRIVE%\COCO_LOGBOOK
echo Detected USB Drive: %DRIVE%
echo Target folder: %DEST%

npm -v >nul 2>&1
if %errorlevel% neq 0 (
  echo ERROR: Node.js and npm must be installed.
  pause
  exit /b
)

echo.
echo Building latest version...
call npm install
call npm run build

if not exist "dist" (
  echo ❌ ERROR: Build failed or 'dist' folder missing.
  pause
  exit /b
)

echo.
echo Copying build to %DEST% ...
xcopy "dist" "%DEST%" /E /H /Y >nul

if %errorlevel% neq 0 (
  echo ❌ Error during copy.
) else (
  echo ✅ Deployment complete!
  echo Files copied to: %DEST%
  echo Open index.html on the USB drive to view offline.
)

pause
