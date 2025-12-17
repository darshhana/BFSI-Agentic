# Complete Windows Setup Guide - Step by Step

## Step 1: Install FVM

Choose ONE of these methods:

### Option A: Using winget (Easiest - Windows 10/11)

Open PowerShell as Administrator:
```powershell
winget install LeoFarias.FVM
```

Restart your terminal after installation.

### Option B: Manual Download

1. Open browser and go to: https://github.com/leoafarias/fvm/releases
2. Download the latest `fvm-windows-x64.exe`
3. Create folder: `C:\Tools\FVM` (or any folder you prefer)
4. Move the downloaded file there and rename it to `fvm.exe`
5. Add to PATH:
   - Press `Win + R`, type `sysdm.cpl`, press Enter
   - Go to "Advanced" tab → "Environment Variables"
   - Under "User variables", find "Path" and click "Edit"
   - Click "New" and add: `C:\Tools\FVM` (or your folder path)
   - Click OK on all dialogs
6. **Restart your terminal/PowerShell**

### Option C: Using Chocolatey (if installed)

```powershell
choco install fvm
```

## Step 2: Verify FVM Installation

Open a NEW PowerShell window and run:
```powershell
fvm --version
```

You should see a version number. If not, FVM is not in your PATH - go back to Step 1.

## Step 3: Setup Flutter Project

Navigate to the project and run these commands:

```powershell
cd C:\Users\ayush\OneDrive\Documents\d-agentic\d-agentic\flutter_app

# Install Flutter version (3.24.0)
fvm install

# Use the Flutter version for this project
fvm use

# Install Flutter dependencies
fvm flutter pub get
```

## Step 4: Verify Setup

```powershell
# Check FVM version
fvm --version

# Check Flutter version (via FVM)
fvm flutter --version

# Check if dependencies are installed
fvm flutter doctor
```

## Step 5: Run the App (Android)

```powershell
# Make sure you have an Android device connected or emulator running
fvm flutter devices

# Run the app
fvm flutter run
```

## Step 6: Build APK (Android)

```powershell
# Build release APK
fvm flutter build apk --release

# APK will be at: build\app\outputs\flutter-apk\app-release.apk
```

## Quick Setup Script

Once FVM is installed, you can run:

```powershell
cd flutter_app
.\setup_fvm.bat
```

Or manually run:
```powershell
fvm install
fvm use
fvm flutter pub get
```

## Troubleshooting

### "fvm is not recognized"
- Make sure you restarted your terminal after installing FVM
- Verify FVM is in PATH: `$env:Path -split ';' | Select-String fvm`
- If not found, add FVM folder to PATH (see Step 1, Option B)

### "Execution Policy Error"
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### "Flutter version not found"
```powershell
fvm install
fvm use
```

### Network/Download Issues
- Check your internet connection
- Try downloading FVM manually from GitHub
- Use a VPN if GitHub is blocked

## Important Notes

- **Always use `fvm flutter` instead of `flutter`**
- FVM manages Flutter versions per project
- The Flutter SDK is stored in `.fvm/flutter_sdk` (don't commit this)
- Android development only - no iOS setup needed

## Next Steps After Setup

1. ✅ FVM installed and verified
2. ✅ Flutter version installed via FVM
3. ✅ Dependencies installed
4. ✅ App ready to run

Run: `fvm flutter run` to start the app!

