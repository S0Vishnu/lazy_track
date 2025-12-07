# Flutter Setup Script for Windows
# This script helps you set up Flutter for the lazy_track project

Write-Host "=== Flutter Setup Helper ===" -ForegroundColor Cyan
Write-Host ""

# Check if Flutter is already installed
$flutterPaths = @(
    "$env:LOCALAPPDATA\flutter\bin\flutter.bat",
    "C:\flutter\bin\flutter.bat",
    "$env:USERPROFILE\flutter\bin\flutter.bat",
    "$env:ProgramFiles\flutter\bin\flutter.bat"
)

$flutterFound = $false
$flutterPath = $null

foreach ($path in $flutterPaths) {
    if (Test-Path $path) {
        $flutterPath = Split-Path (Split-Path $path -Parent) -Parent
        $flutterFound = $true
        Write-Host "Flutter found at: $flutterPath" -ForegroundColor Green
        break
    }
}

if (-not $flutterFound) {
    Write-Host "Flutter not found in common locations" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "To install Flutter:" -ForegroundColor Cyan
    Write-Host "1. Download Flutter SDK from: https://docs.flutter.dev/get-started/install/windows" -ForegroundColor White
    Write-Host "2. Extract to a location like C:\flutter" -ForegroundColor White
    Write-Host "3. Add Flutter to your PATH (run as Administrator):" -ForegroundColor White
    Write-Host "   [Environment]::SetEnvironmentVariable('Path', `$env:Path + ';C:\flutter\bin', 'User')" -ForegroundColor Gray
    Write-Host "4. Restart your terminal and run: flutter doctor" -ForegroundColor White
    Write-Host ""
    Write-Host "Or use Git to clone Flutter:" -ForegroundColor Cyan
    Write-Host "   git clone https://github.com/flutter/flutter.git -b stable C:\flutter" -ForegroundColor Gray
    Write-Host ""
    exit 1
}

# Check if Flutter is in PATH
$flutterInPath = $false
$pathEntries = $env:PATH -split ';'
foreach ($entry in $pathEntries) {
    if ($entry -like '*flutter*bin*') {
        $flutterInPath = $true
        Write-Host "Flutter is in PATH" -ForegroundColor Green
        break
    }
}

if (-not $flutterInPath) {
    Write-Host "Flutter is not in PATH" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Adding Flutter to PATH for current session..." -ForegroundColor Cyan
    $env:PATH += ";$flutterPath\bin"
    Write-Host "Flutter added to PATH (current session only)" -ForegroundColor Green
    Write-Host ""
    Write-Host "To add Flutter to PATH permanently, run this command:" -ForegroundColor Cyan
    $binPath = "$flutterPath\bin"
    Write-Host "  [Environment]::SetEnvironmentVariable('Path', `$env:Path + ';$binPath', 'User')" -ForegroundColor Gray
    Write-Host ""
}

# Try to run flutter doctor
Write-Host "Running flutter doctor..." -ForegroundColor Cyan
try {
    & "$flutterPath\bin\flutter.bat" doctor
} catch {
    Write-Host "Error running flutter doctor: $_" -ForegroundColor Red
    Write-Host "Make sure Flutter is properly installed." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "After Flutter is set up, run:" -ForegroundColor Cyan
Write-Host "  flutter pub get" -ForegroundColor White
Write-Host "  flutter run" -ForegroundColor White
