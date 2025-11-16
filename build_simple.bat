@echo off
echo ========================================
echo Word Clock App - Simple Build Script
echo ========================================
echo.

REM Check if gradlew exists
if not exist "gradlew.bat" (
    echo ERROR: gradlew.bat not found!
    echo.
    echo Please use Android Studio to build:
    echo 1. Open project in Android Studio
    echo 2. Build -^> Build Bundle(s) / APK(s) -^> Build APK(s)
    echo.
    pause
    exit /b 1
)

echo Building APK...
echo.

REM Clean first
call gradlew.bat clean

REM Build debug APK
call gradlew.bat assembleDebug

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo BUILD SUCCESSFUL!
    echo ========================================
    echo.
    echo APK location:
    echo app\build\outputs\apk\debug\app-debug.apk
    echo.
    echo You can now install this APK on your Android device!
    echo.
) else (
    echo.
    echo ========================================
    echo BUILD FAILED!
    echo ========================================
    echo.
    echo Please check the error messages above.
    echo Try using Android Studio instead.
    echo.
)

pause

