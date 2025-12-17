@echo off
echo ========================================
echo Flutter Project Setup (After FVM Install)
echo ========================================
echo.

REM Check if FVM is installed
where fvm >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] FVM is not installed or not in PATH
    echo.
    echo Please install FVM first:
    echo   1. winget install LeoFarias.FVM
    echo   2. Or download from: https://github.com/leoafarias/fvm/releases
    echo   3. Add to PATH and restart terminal
    echo.
    pause
    exit /b 1
)

echo [OK] FVM found
fvm --version
echo.

REM Install Flutter version
echo [STEP 1/3] Installing Flutter 3.24.0 via FVM...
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

REM Verify
echo ========================================
echo Verification
echo ========================================
echo.
echo FVM version:
fvm --version
echo.
echo Flutter version:
fvm flutter --version
echo.
echo Flutter doctor:
fvm flutter doctor
echo.

echo ========================================
echo Setup Complete!
echo ========================================
echo.
echo Next commands:
echo   fvm flutter run          - Run the app
echo   fvm flutter build apk    - Build APK
echo.
pause

