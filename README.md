# Word Clock Android App

Android app for controlling Word Clock ESP32 via Bluetooth.

## Features

- Connect to ESP32 via Bluetooth
- Control clock modes (Clock, DiClock, Spiral)
- Set time and sync with phone time
- Adjust brightness
- Configure night mode
- Change colors
- Automatic mode change toggle

## Building the APK

### Option 1: Using Android Studio (Recommended)

1. Open Android Studio
2. Click "Open" and select the `WordClockApp` folder
3. Wait for Gradle sync to complete
4. Click "Build" > "Build Bundle(s) / APK(s)" > "Build APK(s)"
5. The APK will be in `app/build/outputs/apk/debug/app-debug.apk`

### Option 2: Using Command Line

Prerequisites:
- Android SDK installed
- Gradle installed

```bash
cd WordClockApp
./gradlew assembleDebug
```

The APK will be in `app/build/outputs/apk/debug/app-debug.apk`

## Installation

1. Transfer the APK to your Android device
2. Enable "Install from Unknown Sources" in Android settings
3. Open the APK file and install

## Usage

1. **Pair the ESP32 device first:**
   - Go to Android Bluetooth settings
   - Pair with device named "WordClock"

2. **Open the app:**
   - Click "Connect" button
   - App will connect to the paired WordClock device

3. **Control the clock:**
   - Select mode (Clock, DiClock, Spiral)
   - Set time or sync with phone time
   - Adjust brightness slider
   - Toggle night mode
   - Change colors by tapping color buttons
   - Configure night mode start/end times

## Permissions

The app requires the following permissions:
- Bluetooth
- Bluetooth Admin
- Bluetooth Connect
- Bluetooth Scan
- Location (required for Bluetooth scanning on Android 6.0+)

## Troubleshooting

- **Can't find device:** Make sure ESP32 is powered on and Bluetooth is enabled. Pair the device in Android Bluetooth settings first.
- **Connection fails:** Check that Bluetooth is enabled on your phone and the ESP32 is in range.
- **App crashes:** Make sure all permissions are granted in Android settings.

## ESP32 Setup

1. Upload `wordclock_esp32_bluetooth.ino` to your ESP32
2. Make sure to include all required files:
   - `wordclockfunctions.ino`
   - `animationfunctions.ino`
   - `ledmatrix.h` and `ledmatrix.cpp`
   - `own_font.h` and `own_font.cpp`
3. The ESP32 will appear as "WordClock" in Bluetooth devices



