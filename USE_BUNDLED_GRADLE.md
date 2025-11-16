# Use Android Studio's Bundled Gradle (BEST SOLUTION)

## The Problem
SSL errors when downloading Gradle from the internet.

## The Solution
Use Android Studio's bundled Gradle - it's already installed and doesn't need to download!

## Steps:

1. **Open Settings:**
   - **File → Settings** (or **Android Studio → Preferences** on Mac)

2. **Navigate to Gradle Settings:**
   - Go to: **Build, Execution, Deployment → Gradle**

3. **Select "Use default gradle wrapper (recommended)":**
   - Under "Gradle projects"
   - Select the radio button: **"Use default gradle wrapper (recommended)"**
   - OR select: **"Use Gradle from: 'gradle-wrapper.properties' file"**
   - Make sure "Gradle JDK" is set to Android Studio's bundled JDK

4. **Apply and Sync:**
   - Click **Apply** → **OK**
   - Click **"Sync Project with Gradle Files"** (elephant icon in toolbar)

5. **If still having issues:**
   - **File → Invalidate Caches / Restart → Invalidate and Restart**
   - After restart, try syncing again

## Alternative: Manual Gradle Location

If the above doesn't work:

1. **File → Settings → Build, Execution, Deployment → Gradle**
2. Select: **"Use Gradle from: specified location"**
3. Point to Android Studio's Gradle installation:
   - Usually: `C:\Program Files\Android\Android Studio\gradle\gradle-8.0\` (or similar)
   - Or find it in: Android Studio installation folder → gradle → gradle-X.X

## Why This Works

Android Studio comes with Gradle pre-installed. Using it avoids:
- SSL/network issues
- Download time
- Version compatibility problems

This is the recommended approach and should solve your SSL error!

