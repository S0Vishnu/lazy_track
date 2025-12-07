# Installing Flutter on Windows

## Quick Installation Guide

### Option 1: Download Flutter SDK (Recommended)

1. **Download Flutter SDK:**
   - Visit: https://docs.flutter.dev/get-started/install/windows
   - Download the latest stable release ZIP file

2. **Extract Flutter:**
   - Extract the ZIP to a location like `C:\flutter` or `%USERPROFILE%\flutter`
   - **Important:** Don't install Flutter in a path with spaces or special characters

3. **Add Flutter to PATH:**
   
   Open PowerShell as Administrator and run:
   ```powershell
   [Environment]::SetEnvironmentVariable('Path', $env:Path + ';C:\flutter\bin', 'User')
   ```
   
   Replace `C:\flutter\bin` with your actual Flutter installation path.

4. **Restart your terminal** and verify:
   ```powershell
   flutter doctor
   ```

### Option 2: Install via Git

```powershell
# Clone Flutter repository
git clone https://github.com/flutter/flutter.git -b stable C:\flutter

# Add to PATH
[Environment]::SetEnvironmentVariable('Path', $env:Path + ';C:\flutter\bin', 'User')
```

### Option 3: Use Chocolatey (if you have it installed)

```powershell
choco install flutter
```

## After Installation

1. **Run Flutter Doctor:**
   ```powershell
   flutter doctor
   ```
   This will check your setup and show what else you need to install.

2. **Install Dependencies:**
   - Android Studio (for Android development)
   - VS Code with Flutter extension (optional but recommended)
   - Chrome (for web development)

3. **Get Project Dependencies:**
   ```powershell
   cd C:\Users\vishn\Documents\GitHub\lazy_track
   flutter pub get
   ```

4. **Run the App:**
   ```powershell
   flutter run
   ```

## Troubleshooting

### Flutter command not found
- Make sure you've added Flutter to PATH
- Restart your terminal/PowerShell
- Verify the path: `Test-Path C:\flutter\bin\flutter.bat`

### Permission errors
- Run PowerShell as Administrator when modifying PATH
- Check that the Flutter folder has proper permissions

### Need help?
- Run the setup script: `.\setup_flutter.ps1`
- Check Flutter documentation: https://docs.flutter.dev
- Run `flutter doctor -v` for detailed diagnostics

