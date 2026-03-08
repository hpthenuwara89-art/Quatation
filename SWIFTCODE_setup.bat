@echo off
title SWIFT CODE — APK Setup
color 0A
echo.
echo  ================================================
echo   SWIFT CODE Invoice System — APK Setup Script
echo  ================================================
echo.

:: Check Node.js
node -v >nul 2>&1
if %errorlevel% neq 0 (
    color 0C
    echo  [ERROR] Node.js install naha!
    echo.
    echo  1. https://nodejs.org → LTS version download karanna
    echo  2. Install karala meka again run karanna
    echo.
    pause
    exit /b 1
)
echo  [OK] Node.js found: 
node -v

:: Create project folder
if not exist "C:\swiftcode" mkdir C:\swiftcode
echo  [OK] Folder: C:\swiftcode

:: Copy HTML file
if exist "04_full_app_demo.html" (
    if not exist "C:\swiftcode\www" mkdir C:\swiftcode\www
    copy /Y "04_full_app_demo.html" "C:\swiftcode\www\index.html" >nul
    echo  [OK] HTML file copied to www\index.html
) else (
    color 0E
    echo  [WARN] 04_full_app_demo.html this folder eke naha.
    echo         Script eka HTML file eka thiyena folder eke run karanna.
    echo.
)

cd /d C:\swiftcode

:: Init npm if needed
if not exist "package.json" (
    echo  [..] npm init...
    call npm init -y >nul 2>&1
    echo  [OK] package.json created
)

:: Install Capacitor
echo.
echo  [..] Capacitor install karanne... (2-5 min)
call npm install @capacitor/core @capacitor/cli @capacitor/android >nul 2>&1
echo  [OK] Capacitor installed

:: Write capacitor config
echo  [..] capacitor.config.json creating...
(
echo {
echo   "appId": "com.swiftcode.invoice",
echo   "appName": "SWIFT CODE",
echo   "webDir": "www",
echo   "android": {
echo     "allowMixedContent": true,
echo     "webContentsDebuggingEnabled": false
echo   },
echo   "server": {
echo     "androidScheme": "https"
echo   }
echo }
) > capacitor.config.json
echo  [OK] capacitor.config.json created

:: Add Android platform
if not exist "android" (
    echo  [..] Android platform add karanne...
    call npx cap add android >nul 2>&1
    echo  [OK] Android platform added
) else (
    echo  [OK] Android platform already exists
)

:: Sync
echo  [..] Syncing...
call npx cap sync android >nul 2>&1
echo  [OK] Sync complete

echo.
echo  ================================================
echo   SETUP COMPLETE!
echo  ================================================
echo.
echo  Dan karanna:
echo.
echo   1. Android Studio open karanna:
echo      https://developer.android.com/studio
echo      (install naha nam download karanna)
echo.
echo   2. Meka run karanna:
echo      npx cap open android
echo.
echo   3. Android Studio eke:
echo      Build → Generate Signed Bundle/APK → APK
echo      → Create new keystore → release → Finish
echo.
echo   APK location:
echo   C:\swiftcode\android\app\release\app-release.apk
echo.
echo  ================================================
echo.

set /p OPEN="Android folder open karamu da? (y/n): "
if /i "%OPEN%"=="y" (
    call npx cap open android
)

pause
