# Building the Android App

## Quick Fix for Gradle Error

The build files have been updated to use compatible versions:
- Android Gradle Plugin: 7.4.2 (instead of 8.1.0)
- Gradle: 7.5
- Compile SDK: 33 (instead of 34)

## Building in Android Studio

1. **Open the project:**
   - Open Android Studio
   - Click "Open" and select the `WordClockApp` folder
   - Wait for Gradle sync to complete (may take a few minutes first time)

2. **If Gradle sync fails:**
   - Go to File → Settings → Build, Execution, Deployment → Gradle
   - Make sure "Use Gradle from: 'gradle-wrapper.properties' file" is selected
   - Click "Sync Project with Gradle Files" button

3. **Build the APK:**
   - Click Build → Build Bundle(s) / APK(s) → Build APK(s)
   - Wait for build to complete
   - APK will be in: `app/build/outputs/apk/debug/app-debug.apk`

## Building from Command Line

### Windows:
```cmd
cd WordClockApp
gradlew.bat assembleDebug
```

### Linux/Mac:
```bash
cd WordClockApp
./gradlew assembleDebug
```

**Note:** If `gradlew` doesn't exist, Android Studio will generate it automatically when you sync the project.

## Troubleshooting

### "Gradle sync failed"
- Make sure you have internet connection (Gradle downloads dependencies)
- Try: File → Invalidate Caches / Restart
- Delete `.gradle` folder in project root and sync again

### "SDK not found"
- Go to Tools → SDK Manager
- Install Android SDK Platform 33
- Install Android SDK Build-Tools

### "Java version error"
- Android Studio should use its bundled JDK
- If issues, go to File → Project Structure → SDK Location
- Set JDK location to Android Studio's JDK

## Requirements

- Android Studio (latest stable version)
- Android SDK Platform 33
- Java JDK 11 or higher (bundled with Android Studio)


