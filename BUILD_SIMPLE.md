# Simple APK Build Instructions

Since Android Studio is having issues, here are alternative ways to get the APK:

## Option 1: Use Online Build Service (EASIEST)

### GitHub Codespaces / GitPod:
1. Upload project to GitHub
2. Use online IDE to build
3. Download APK

### Appetize.io or similar:
- Some services can build APKs online

## Option 2: Use Command Line (If you have Android SDK)

```bash
cd WordClockApp
./gradlew assembleDebug
# APK will be in: app/build/outputs/apk/debug/app-debug.apk
```

## Option 3: Use Android Studio's Terminal

1. Open Android Studio
2. Open Terminal (bottom panel)
3. Run:
   ```
   cd WordClockApp
   gradlew.bat assembleDebug
   ```

## Option 4: Minimal Build Script

I'll create a simple build script that might work better.

