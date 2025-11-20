# Appium Inspector Setup Script for Windows PowerShell
# This script provides an interactive menu for setting up and running Appium Inspector

param(
    [switch]$Quick = $false
)

function Show-Menu {
    Clear-Host
    Write-Host "======================================"
    Write-Host "Appium Inspector - Debug Tool"
    Write-Host "======================================"
    Write-Host ""
    Write-Host "1. Check Appium Server Status"
    Write-Host "2. Start Appium Server"
    Write-Host "3. Check Android Emulator"
    Write-Host "4. Install Lucy APK to Emulator"
    Write-Host "5. Start Appium Inspector"
    Write-Host "6. Full Setup (1-5 in sequence)"
    Write-Host "7. View Setup Guide"
    Write-Host "8. Exit"
    Write-Host ""
}

function Check-AppiumServer {
    Write-Host "Checking Appium Server status..."
    $port = netstat -ano | findstr :4723
    if ($port) {
        Write-Host "✓ Appium Server is RUNNING on port 4723" -ForegroundColor Green
        return $true
    }
    else {
        Write-Host "✗ Appium Server is NOT running on port 4723" -ForegroundColor Red
        return $false
    }
}

function Start-AppiumServer {
    Write-Host "Starting Appium Server..."
    Write-Host "Note: A new window will open for the Appium Server"
    Write-Host ""
    
    # Start Appium in a new PowerShell window
    Start-Process powershell -ArgumentList "appium"
    
    Write-Host "Appium Server starting in new window..."
    Start-Sleep -Seconds 3
    Write-Host "✓ Appium Server should be running now" -ForegroundColor Green
}

function Check-Emulator {
    Write-Host "Checking Android Emulator..."
    $devices = adb devices
    
    if ($devices -match "emulator.*device") {
        Write-Host "✓ Emulator is connected:" -ForegroundColor Green
        $devices | Select-String "emulator.*device"
        return $true
    }
    else {
        Write-Host "✗ No emulator connected" -ForegroundColor Red
        Write-Host ""
        Write-Host "To start emulator:"
        Write-Host "  1. List available: emulator -list-avds"
        Write-Host "  2. Start: emulator -avd <emulator-name>"
        return $false
    }
}

function Install-LucyAPK {
    Write-Host "Installing Lucy APK..."
    
    # Check if APK exists
    if (-not (Test-Path "apps/Lucy.apk")) {
        Write-Host "✗ Lucy.apk not found in apps/ directory" -ForegroundColor Red
        return
    }
    
    # Install APK
    Write-Host "Installing to connected emulator..."
    adb install apps/Lucy.apk
    
    Write-Host ""
    Write-Host "✓ Installation complete" -ForegroundColor Green
}

function Start-Inspector {
    Write-Host "Starting Appium Inspector..."
    Write-Host ""
    Write-Host "Instructions:"
    Write-Host "1. Click 'Start Session'"
    Write-Host "2. Verify connection details:"
    Write-Host "   - Host: 127.0.0.1"
    Write-Host "   - Port: 4723"
    Write-Host "3. Load capabilities from: appium-inspector-config.json"
    Write-Host "4. Click 'Start Session' again"
    Write-Host "5. Use inspect tool to find element locators"
    Write-Host ""
    Write-Host "Starting Inspector..."
    
    appium-inspector
}

function Show-SetupGuide {
    if (Test-Path "INSPECTOR_SETUP.md") {
        Get-Content "INSPECTOR_SETUP.md" | Out-Host
    }
    else {
        Write-Host "Setup guide not found"
    }
}

function Run-FullSetup {
    Write-Host "Running Full Setup..." -ForegroundColor Cyan
    Write-Host ""
    
    # Step 1: Check Server
    Write-Host "[1/5] Checking Appium Server..." -ForegroundColor Yellow
    if (-not (Check-AppiumServer)) {
        Write-Host ""
        Write-Host "Starting Appium Server..."
        Start-AppiumServer
    }
    Write-Host ""
    
    # Step 2: Check Emulator
    Write-Host "[2/5] Checking Emulator..." -ForegroundColor Yellow
    if (-not (Check-Emulator)) {
        Write-Host "Please start the emulator manually and press Enter..."
        Read-Host
    }
    Write-Host ""
    
    # Step 3: Install APK
    Write-Host "[3/5] Installing Lucy APK..." -ForegroundColor Yellow
    Install-LucyAPK
    Write-Host ""
    
    # Step 4: Wait for user
    Write-Host "[4/5] Waiting for setup completion..." -ForegroundColor Yellow
    Write-Host "Press Enter to continue to Appium Inspector..."
    Read-Host
    Write-Host ""
    
    # Step 5: Start Inspector
    Write-Host "[5/5] Starting Appium Inspector..." -ForegroundColor Yellow
    Start-Inspector
}

# Main Loop
if ($Quick) {
    Start-Inspector
}
else {
    do {
        Show-Menu
        $choice = Read-Host "Enter your choice (1-8)"
        Write-Host ""
        
        switch ($choice) {
            "1" { Check-AppiumServer }
            "2" { Start-AppiumServer }
            "3" { Check-Emulator }
            "4" { Install-LucyAPK }
            "5" { Start-Inspector }
            "6" { Run-FullSetup }
            "7" { Show-SetupGuide }
            "8" { Write-Host "Exiting..."; break }
            default { Write-Host "Invalid choice. Please try again." -ForegroundColor Red }
        }
        
        if ($choice -ne "8") {
            Write-Host ""
            Read-Host "Press Enter to continue"
        }
    } while ($choice -ne "8")
}
