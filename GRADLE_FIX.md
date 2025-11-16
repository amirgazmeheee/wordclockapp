# Gradle Download Fix

## Problem
SSL error when downloading Gradle distribution.

## Solutions (try in order):

### Solution 1: Use Android Studio's Bundled Gradle (EASIEST)

1. In Android Studio: **File → Settings → Build, Execution, Deployment → Gradle**
2. Select: **"Use Gradle from: 'gradle-wrapper.properties' file"**
3. If that doesn't work, try: **"Use Gradle from: specified location"**
   - Point to Android Studio's bundled Gradle (usually in Android Studio installation folder)

### Solution 2: Manual Gradle Download

1. Download Gradle manually:
   - Go to: https://gradle.org/releases/
   - Download: **Gradle 7.6** (binary-only)
   - Extract to: `C:\Users\YourUsername\.gradle\wrapper\dists\gradle-7.6-bin\`

2. Or let Android Studio download it:
   - Close Android Studio
   - Delete: `WordClockApp\.gradle` folder (if exists)
   - Reopen Android Studio
   - It will try to download again

### Solution 3: Change Gradle Version

The gradle-wrapper.properties has been updated to use Gradle 7.6.
If still failing, try:

1. Open `gradle/wrapper/gradle-wrapper.properties`
2. Change to: `gradle-7.4.2-bin.zip` or `gradle-8.0-bin.zip`

### Solution 4: Use Local Gradle Installation

1. Download Gradle from: https://gradle.org/releases/
2. Extract to a folder (e.g., `C:\gradle`)
3. In Android Studio: **File → Settings → Build, Execution, Deployment → Gradle**
4. Select: **"Use Gradle from: specified location"**
5. Point to the extracted Gradle folder

### Solution 5: Fix SSL/Network Issues

If you're behind a corporate firewall/proxy:

1. Configure proxy in Android Studio:
   - **File → Settings → Appearance & Behavior → System Settings → HTTP Proxy**
   - Set your proxy settings

2. Or disable SSL verification (NOT RECOMMENDED for production):
   - Add to `gradle.properties`:
   ```
   systemProp.javax.net.ssl.trustStore=NONE
   ```

## Quick Fix (Most Common)

1. **File → Invalidate Caches / Restart → Invalidate and Restart**
2. After restart, try syncing again
3. If still fails, delete `.gradle` folder in project root and try again

## Alternative: Use Android Studio's Built-in Gradle

1. **File → Settings → Build, Execution, Deployment → Gradle**
2. Select: **"Use default gradle wrapper (recommended)"**
3. Android Studio will use its bundled Gradle version


