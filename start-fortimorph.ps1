# FortiMorph App Startup Script (from root directory)
Write-Host "Starting FortiMorph App from root directory..." -ForegroundColor Green
Write-Host "Changing to FortiMorph-Clean directory..." -ForegroundColor Yellow
Set-Location "$PSScriptRoot\FortiMorph-Clean"
Write-Host "Current directory: $(Get-Location)" -ForegroundColor Yellow

# Check if package.json exists
if (-not (Test-Path "package.json")) {
    Write-Host "ERROR: package.json not found in FortiMorph-Clean directory!" -ForegroundColor Red
    Write-Host "Please ensure the FortiMorph-Clean folder exists and contains package.json." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "package.json found. Starting Expo development server..." -ForegroundColor Cyan
npm start
