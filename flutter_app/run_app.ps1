# Add Flutter to PATH
$env:Path = "$env:USERPROFILE\flutter\bin;$env:Path"

# Navigate to project directory
Set-Location $PSScriptRoot

# Run the app on connected Android device
flutter run -d RZ8RA0CLMPW

