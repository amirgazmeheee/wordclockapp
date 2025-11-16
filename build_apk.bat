@echo off
echo Building Word Clock APK...
echo.

if not exist "gradlew.bat" (
    echo Error: gradlew.bat not found. Please use Android Studio to build the APK.
    pause
    exit /b 1
)

call gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Build successful!
    echo APK location: app\build\outputs\apk\debug\app-debug.apk
) else (
    echo.
    echo Build failed!
)

pause



