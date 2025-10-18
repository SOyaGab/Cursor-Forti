@echo off
echo Starting FortiMorph App from root directory...
echo Changing to FortiMorph-Clean directory...
cd /d "%~dp0FortiMorph-Clean"
echo Current directory: %CD%
echo Checking if package.json exists...
if not exist "package.json" (
    echo ERROR: package.json not found in FortiMorph-Clean directory!
    echo Please ensure the FortiMorph-Clean folder exists and contains package.json.
    pause
    exit /b 1
)
echo Starting Expo development server...
npm start
pause
