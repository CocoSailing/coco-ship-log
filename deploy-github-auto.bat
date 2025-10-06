@echo off
echo ===========================================
echo   COCO Ship Log - Automatic GitHub Deploy
echo ===========================================

echo.
echo Building and deploying for user: CocoSailing
echo.

git --version >nul 2>&1
if %errorlevel% neq 0 (
  echo ERROR: Git is not installed or not in PATH.
  pause
  exit /b
)

npm -v >nul 2>&1
if %errorlevel% neq 0 (
  echo ERROR: Node.js and npm must be installed.
  pause
  exit /b
)

call npm install

if not exist ".git" (
  echo Initializing new git repository...
  git init
  git add .
  git commit -m "Initial commit"
  git branch -M main
  git remote add origin https://github.com/CocoSailing/coco-ship-log.git
  echo.
  echo Creating GitHub repo via API...
  powershell -Command "$t=Read-Host 'Enter your GitHub personal access token'; Invoke-RestMethod -Uri 'https://api.github.com/user/repos' -Headers @{Authorization='token '+$t} -Method Post -Body (@{name='coco-ship-log'} | ConvertTo-Json) -ContentType 'application/json'"
)

git add .
git commit -m "Deploy update" || echo No changes to commit
git push -u origin main

echo.
echo Running npm run deploy...
call npm run deploy

echo.
echo ✅ Deployment complete!
echo Visit your live logbook at:
echo   https://CocoSailing.github.io/coco-ship-log
pause
