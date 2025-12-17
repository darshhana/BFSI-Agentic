@echo off
echo ========================================
echo FVM Setup for Windows - Android Only
echo ========================================
echo.

REM Check if FVM is installed
where fvm >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] FVM is already installed
    fvm --version
    echo.
    goto :setup_project
) else (
    echo [INFO] FVM is not installed
    echo.
    echo Please install FVM using one of these methods:
    echo.
    echo Method 1: Using winget (Recommended)
    echo   winget install LeoFarias.FVM
    echo.
    echo Method 2: Download manually
    echo   1. Go to: https://github.com/leoafarias/fvm/releases
    echo   2. Download: fvm-windows-x64.exe
    echo   3. Rename to: fvm.exe
    echo   4. Add to PATH or place in a folder in PATH
    echo.
    echo Method 3: Using Chocolatey (if installed)
    echo   choco install fvm
    echo.
    echo After installing FVM, run this script again.
    echo.
    pause
    exit /b 1
)

:setup_project
echo ========================================
echo Setting up Flutter project with FVM
echo ========================================
echo.

REM Check if .fvmrc exists
if not exist ".fvmrc" (
    echo [ERROR] .fvmrc file not found!
    pause
    exit /b 1
)

echo [INFO] Found .fvmrc file
echo.

REM Install Flutter version
echo [STEP 1/3] Installing Flutter version via FVM...
fvm install
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install Flutter version
    pause
    exit /b 1
)
echo [OK] Flutter version installed
echo.

REM Use the Flutter version
echo [STEP 2/3] Configuring FVM for this project...
fvm use
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to configure FVM
    pause
    exit /b 1
)
echo [OK] FVM configured
echo.

REM Install dependencies
echo [STEP 3/3] Installing Flutter dependencies...
fvm flutter pub get
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)
echo [OK] Dependencies installed
echo.

REM Verify setup
echo ========================================
echo Verification
echo ========================================
echo.
echo FVM version:
fvm --version
echo.
echo Flutter version (via FVM):
fvm flutter --version
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next steps:
echo   - Run the app: fvm flutter run
echo   - Build APK: fvm flutter build apk --release
echo   - Always use 'fvm flutter' instead of 'flutter'
echo.
pause

