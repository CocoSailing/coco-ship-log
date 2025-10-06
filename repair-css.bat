@echo off
title COCO Ship Log - CSS Repair Utility
echo ===========================================
echo   COCO Ship Log - Tailwind CSS Repair Tool
echo ===========================================

set "TARGET=src\index.css"

if not exist "%TARGET%" (
  echo ❌ ERROR: %TARGET% not found.
  pause
  exit /b
)

echo.
echo Fixing Tailwind CSS directives and line endings...
(
  echo @tailwind base;
  echo @tailwind components;
  echo @tailwind utilities;
) > "%TARGET%"

echo.
echo ✅ index.css repaired successfully.
echo.
echo Verifying Tailwind configuration files...

if not exist "tailwind.config.js" (
  echo Creating default tailwind.config.js ...
  (
    echo /** @type {import('tailwindcss').Config} */
    echo export default {
    echo   content: ["./index.html", "./src/**/*.{js,ts,jsx,tsx}"],
    echo   theme: { extend: {} },
    echo   plugins: [],
    echo };
  ) > tailwind.config.js
  echo ✅ tailwind.config.js created.
)

if not exist "postcss.config.js" (
  echo Creating default postcss.config.js ...
  (
    echo export default {
    echo   plugins: {
    echo     tailwindcss: {},
    echo     autoprefixer: {},
    echo   },
    echo };
  ) > postcss.config.js
  echo ✅ postcss.config.js created.
)

echo.
echo ✅ All files verified.
echo.
echo Restarting development server...
npm run dev
pause
