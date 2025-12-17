# FVM Setup Script for Windows
# This script downloads and sets up FVM for the Flutter project

Write-Host "Setting up FVM for Windows..." -ForegroundColor Cyan

# Check if FVM is already installed
$fvmPath = Get-Command fvm -ErrorAction SilentlyContinue
if ($fvmPath) {
    Write-Host "FVM is already installed at: $($fvmPath.Source)" -ForegroundColor Green
    fvm --version
} else {
    Write-Host "FVM not found. Installing FVM..." -ForegroundColor Yellow
    
    # Try to install via pub (if Dart is available)
    $dartPath = Get-Command dart -ErrorAction SilentlyContinue
    if ($dartPath) {
        Write-Host "Installing FVM via Dart pub..." -ForegroundColor Yellow
        dart pub global activate fvm
        $pubCachePath = Join-Path $env:USERPROFILE ".pub-cache\bin"
        if (Test-Path $pubCachePath) {
            $env:Path += ";$pubCachePath"
            [Environment]::SetEnvironmentVariable('Path', $env:Path, [EnvironmentVariableTarget]::User)
            Write-Host "FVM installed via Dart pub" -ForegroundColor Green
        }
    } else {
        Write-Host "Dart is not in PATH. Please install Flutter/Dart first, or:" -ForegroundColor Yellow
        Write-Host "   1. Download FVM manually from: https://github.com/leoafarias/fvm/releases" -ForegroundColor Yellow
        Write-Host "   2. Or install via winget: winget install LeoFarias.FVM" -ForegroundColor Yellow
        Write-Host "   3. Or install via Chocolatey: choco install fvm" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "For now, we'll proceed assuming you'll install FVM manually." -ForegroundColor Yellow
    }
}

# Navigate to flutter_app directory
$flutterAppPath = Join-Path $PSScriptRoot "."
if (-not (Test-Path $flutterAppPath)) {
    Write-Host "flutter_app directory not found!" -ForegroundColor Red
    exit 1
}

Set-Location $flutterAppPath
Write-Host "Changed to: $(Get-Location)" -ForegroundColor Cyan

# Check if .fvmrc exists
if (Test-Path ".fvmrc") {
    Write-Host ".fvmrc file found" -ForegroundColor Green
    $fvmrcContent = Get-Content ".fvmrc" -Raw
    if ($fvmrcContent -match 'flutter:\s*"([^"]+)"') {
        $flutterVersion = $matches[1]
        Write-Host "Flutter version: $flutterVersion" -ForegroundColor Cyan
    } else {
        Write-Host "Could not parse Flutter version from .fvmrc" -ForegroundColor Yellow
    }
} else {
    Write-Host ".fvmrc file not found!" -ForegroundColor Red
    exit 1
}

# Check if FVM is available now
$fvmCheck = Get-Command fvm -ErrorAction SilentlyContinue
if (-not $fvmCheck) {
    Write-Host ""
    Write-Host "FVM command not found in PATH." -ForegroundColor Yellow
    Write-Host "Please install FVM first using one of these methods:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1: Using winget (Windows Package Manager)" -ForegroundColor Cyan
    Write-Host "  winget install LeoFarias.FVM" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2: Using Chocolatey" -ForegroundColor Cyan
    Write-Host "  choco install fvm" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 3: Using Dart pub (if Dart is installed)" -ForegroundColor Cyan
    Write-Host "  dart pub global activate fvm" -ForegroundColor White
    Write-Host "  Then add to PATH: %USERPROFILE%\.pub-cache\bin" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 4: Manual download" -ForegroundColor Cyan
    Write-Host "  Download from: https://github.com/leoafarias/fvm/releases" -ForegroundColor White
    Write-Host "  Add to PATH after extracting" -ForegroundColor White
    Write-Host ""
    Write-Host "After installing FVM, run this script again or run:" -ForegroundColor Yellow
    Write-Host "  fvm install" -ForegroundColor White
    Write-Host "  fvm use" -ForegroundColor White
    Write-Host "  fvm flutter pub get" -ForegroundColor White
    exit 1
}

# Install Flutter version via FVM
Write-Host ""
Write-Host "Installing Flutter version via FVM..." -ForegroundColor Cyan
fvm install

if ($LASTEXITCODE -eq 0) {
    Write-Host "Flutter version installed" -ForegroundColor Green
} else {
    Write-Host "Failed to install Flutter version" -ForegroundColor Red
    exit 1
}

# Use the Flutter version
Write-Host ""
Write-Host "Setting up FVM for this project..." -ForegroundColor Cyan
fvm use

if ($LASTEXITCODE -eq 0) {
    Write-Host "FVM configured for this project" -ForegroundColor Green
} else {
    Write-Host "Failed to configure FVM" -ForegroundColor Red
    exit 1
}

# Install dependencies
Write-Host ""
Write-Host "Installing Flutter dependencies..." -ForegroundColor Cyan
fvm flutter pub get

if ($LASTEXITCODE -eq 0) {
    Write-Host "Dependencies installed" -ForegroundColor Green
} else {
    Write-Host "Failed to install dependencies" -ForegroundColor Red
    exit 1
}

# Verify setup
Write-Host ""
Write-Host "Verifying setup..." -ForegroundColor Cyan
Write-Host "FVM version:" -ForegroundColor Yellow
fvm --version
Write-Host ""
Write-Host "Flutter version (via FVM):" -ForegroundColor Yellow
fvm flutter --version

Write-Host ""
Write-Host "FVM setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  - Run the app: fvm flutter run" -ForegroundColor White
Write-Host "  - Build APK: fvm flutter build apk --release" -ForegroundColor White
Write-Host "  - Always use 'fvm flutter' instead of 'flutter'" -ForegroundColor White

