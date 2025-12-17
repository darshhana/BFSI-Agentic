@echo off
REM Add Flutter to PATH for this session
set PATH=%USERPROFILE%\flutter\bin;%PATH%

REM Navigate to project directory
cd /d "%~dp0"

REM Run the app on connected Android device
flutter run -d RZ8RA0CLMPW

