@echo off
echo ========================================
echo Word Clock App - Automatic Build
echo ========================================
echo.

REM Check for Android SDK
if exist "%LOCALAPPDATA%\Android\Sdk" (
    set ANDROID_HOME=%LOCALAPPDATA%\Android\Sdk
    echo Android SDK found: %ANDROID_HOME%
) else (
    echo WARNING: Android SDK not found in default location
    echo Please set ANDROID_HOME environment variable
)

REM Check for Java
where java >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Java not found in PATH
    echo Please install Java JDK or use Android Studio
    pause
    exit /b 1
)

echo.
echo Attempting to build APK...
echo This may take several minutes...
echo.

REM Try to use gradlew if it exists
if exist "gradlew.bat" (
    echo Using Gradle wrapper...
    call gradlew.bat assembleDebug
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo ========================================
        echo BUILD SUCCESSFUL!
        echo ========================================
        echo.
        echo APK location:
        echo %CD%\app\build\outputs\apk\debug\app-debug.apk
        echo.
        echo Opening folder...
        start "" "app\build\outputs\apk\debug"
    ) else (
        echo.
        echo ========================================
        echo BUILD FAILED
        echo ========================================
        echo.
        echo Please use Android Studio to build:
        echo 1. Open this project in Android Studio
        echo 2. Build -^> Build APK
        echo.
        echo OR use GitHub Actions (see HOW_TO_GET_APK.md)
    )
) else (
    echo ERROR: gradlew.bat not found
    echo.
    echo Please use Android Studio:
    echo 1. Open this project
    echo 2. Android Studio will generate gradlew automatically
    echo 3. Then Build -^> Build APK
    echo.
    echo OR upload to GitHub and use Actions (automatic build)
)

echo.
pause

