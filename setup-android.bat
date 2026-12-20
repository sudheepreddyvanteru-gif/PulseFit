@echo off
setlocal
cd /d "%~dp0"
echo ======================================
echo   PulseFit - Android project setup
echo ======================================
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js was not found. Install Node.js 24 or later, then reopen this file.
  pause
  exit /b 1
)
for /f "tokens=1 delims=v." %%A in ('node -v') do set NODEMAJOR=%%A
if %NODEMAJOR% LSS 24 (
  echo This project uses Capacitor 9 and requires Node.js 24 or later.
  echo Current version: 
  node -v
  pause
  exit /b 1
)
echo Installing project packages...
call npm install
if errorlevel 1 goto failed
if not exist "android\settings.gradle" if not exist "android\settings.gradle.kts" (
  echo Creating the Android project...
  call npx cap add android
  if errorlevel 1 goto failed
)
echo Syncing web files into Android...
call npx cap sync android
if errorlevel 1 goto failed
echo.
echo Setup complete. Opening Android Studio project...
call npx cap open android
if errorlevel 1 goto failed
pause
exit /b 0
:failed
echo.
echo Setup did not finish. Check the message above and confirm Node.js, Android Studio, and Android SDK are installed.
pause
exit /b 1
