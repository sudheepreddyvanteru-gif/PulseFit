@echo off
setlocal
cd /d "%~dp0"
if not exist "android\gradlew.bat" (
  echo Android project not found. Run setup-android.bat first.
  pause
  exit /b 1
)
call npx cap sync android
if errorlevel 1 goto failed
cd android
call gradlew.bat assembleDebug
if errorlevel 1 goto failed
 echo.
echo APK created at: %CD%\app\build\outputs\apk\debug\app-debug.apk
explorer "%CD%\app\build\outputs\apk\debug"
pause
exit /b 0
:failed
echo APK build failed. Check Android Studio SDK and Gradle setup.
pause
exit /b 1
