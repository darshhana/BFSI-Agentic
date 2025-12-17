# Installing FVM on Windows - Step by Step

## Quick Installation Options

### Option 1: Using Windows Package Manager (winget) - Recommended

Open PowerShell as Administrator and run:
```powershell
winget install LeoFarias.FVM
```

After installation, restart your terminal/PowerShell.

### Option 2: Using Chocolatey

If you have Chocolatey installed:
```powershell
choco install fvm
```

### Option 3: Using Dart Pub (if you have Dart/Flutter installed)

```powershell
dart pub global activate fvm
```

Then add to your PATH:
1. Press `Win + R`, type `sysdm.cpl`, press Enter
2. Go to "Advanced" tab → "Environment Variables"
3. Under "User variables", find "Path" and click "Edit"
4. Click "New" and add: `%USERPROFILE%\.pub-cache\bin`
5. Click OK on all dialogs
6. Restart your terminal

### Option 4: Manual Download

1. Go to: https://github.com/leoafarias/fvm/releases
2. Download the latest `fvm-windows-x64.exe`
3. Rename it to `fvm.exe`
4. Create a folder (e.g., `C:\Tools\FVM`)
5. Move `fvm.exe` to that folder
6. Add that folder to your PATH (see Option 3, steps 1-6)

## Verify Installation

Open a new PowerShell window and run:
```powershell
fvm --version
```

If you see a version number, FVM is installed correctly!

## Setup Project with FVM

After FVM is installed, navigate to the project and run:

```powershell
cd flutter_app
fvm install
fvm use
fvm flutter pub get
```

## Automated Setup Script

We've created a PowerShell script to automate the setup. Run:

```powershell
cd flutter_app
.\setup_fvm_windows.ps1
```

If you get an execution policy error, run:
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\setup_fvm_windows.ps1
```

## Troubleshooting

### "fvm is not recognized"
- Make sure FVM is added to your PATH
- Restart your terminal/PowerShell
- Verify with: `fvm --version`

### Execution Policy Error
```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

### Still Having Issues?
1. Check if FVM is in PATH: `$env:Path -split ';' | Select-String fvm`
2. Try installing via winget (most reliable)
3. Check FVM documentation: https://fvm.app/docs/getting_started/installation

