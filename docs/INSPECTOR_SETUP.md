# Appium Inspector Setup Guide

## Overview

This guide helps you use Appium Inspector to identify correct element locators for the Lucy application.

## Prerequisites

Before starting, ensure:
1. ✅ Appium Server is running on `localhost:4723`
2. ✅ Android emulator is started
3. ✅ Lucy APK is installed on the emulator
4. ✅ Appium Inspector is installed globally

## Step-by-Step Setup

### 1. Start Appium Server

Open a terminal and run:
```powershell
appium
```

The server should start with output like:
```
[Appium] Appium Server v2.x.x listening on http://127.0.0.1:4723
```

### 2. Start Android Emulator

In another terminal:
```powershell
# List available emulators
emulator -list-avds

# Start an emulator (replace 'emulator-5554' with your emulator name)
emulator -avd emulator-5554
```

### 3. Verify App Installation

```powershell
# Check connected devices
adb devices

# Install Lucy APK (if not already installed)
adb install apps/Lucy.apk
```

### 4. Launch Appium Inspector

**Option A: Using the startup script (Windows)**
```powershell
.\start-inspector.bat
```

**Option B: Using the startup script (macOS/Linux)**
```bash
bash start-inspector.sh
```

**Option C: Manual launch**
```powershell
appium-inspector
```

### 5. Configure Session

When Appium Inspector opens:

1. **Click "Start Session"** button (top right)

2. **Fill in the Appium Server connection:**
   - Host: `127.0.0.1`
   - Port: `4723`
   - Path: `/`

3. **Add Desired Capabilities:**
   
   ```json
   {
     "platformName": "Android",
     "automationName": "UiAutomator2",
     "deviceName": "emulator-5554",
     "appPackage": "com.dynamicsplusresource",
     "appActivity": ".MainActivity",
     "autoGrantPermissions": true,
     "newCommandTimeout": 60
   }
   ```

   Or click **"Load Saved Capability Set"** and select `appium-inspector-config.json`

4. **Click "Start Session"**

### 6. Inspect Elements

Once the session is active:

1. **Use the Inspect Tool:**
   - Click the **inspect pointer icon** (top left of Inspector)
   - Tap elements on your emulator screen
   - Inspector will highlight and show element details

2. **Find Element Locators:**
   - Look for the element in the Inspector panel
   - Copy the XPath, ID, or other selector
   - Note the exact locator path

3. **Test Locators:**
   - In the Inspector bottom panel, paste the XPath
   - Click the search icon to highlight the element on screen
   - Verify it matches the intended element

### 7. Update Test Variables

Once you have verified locators:

1. Open `resources/variables.robot`
2. Update the element locators:

```robot
# Example: Update username field locator
${LOGIN_USERNAME_FIELD}      //android.widget.EditText[@resource-id='com.dynamicsplusresource:id/username']
```

3. Save the file

### 8. Re-run Tests

```powershell
python -m robot tests/Lucy/smoke.robot
```

## Common Issues & Solutions

### Issue: "Could not start session" Error

**Cause:** Appium Server not running or wrong address

**Solution:**
```powershell
# Verify Appium is running
netstat -ano | findstr :4723

# If not running, start it
appium
```

### Issue: Device Not Found

**Cause:** Emulator not started or disconnected

**Solution:**
```powershell
# Check connected devices
adb devices

# Start emulator if needed
emulator -avd emulator-5554
```

### Issue: App Package Not Found

**Cause:** App not installed on emulator

**Solution:**
```powershell
# Install Lucy APK
adb install apps/Lucy.apk

# Verify installation
adb shell pm list packages | findstr dynamics
```

### Issue: Element Cannot Be Located

**Cause:** App UI changed or emulator/app state differs

**Solution:**
1. Take a screenshot in Inspector
2. Verify app is on expected screen
3. Use Inspector to find new element locator
4. Update `resources/variables.robot`
5. Re-run tests

## Tips for Finding Locators

1. **Use ID when possible:**
   - More stable than XPath
   - Example: `//android.widget.EditText[@resource-id='com.dynamicsplusresource:id/username']`

2. **Inspect DOM Structure:**
   - Right-click element in Inspector
   - View parent/child elements
   - Find most stable selector

3. **Use Combinations:**
   - Resource ID + class name
   - Index + class name when ID not available

4. **Document Changes:**
   - Update README with locator changes
   - Add comments in `resources/variables.robot`
   - Commit changes to version control

## Next Steps

After updating locators:

1. Run tests locally:
   ```powershell
   python -m robot tests/Lucy/smoke.robot
   ```

2. Verify all tests pass:
   ```powershell
   python -m robot --include smoke tests/
   ```

3. Review test reports:
   - Open `report.html` in browser
   - Check screenshots for verification

4. Commit changes:
   ```powershell
   git add resources/variables.robot
   git commit -m "Update element locators based on Inspector findings"
   ```

## Additional Resources

- [Appium Inspector GitHub](https://github.com/appium/appium-inspector)
- [UIAutomator2 Driver Documentation](http://appium.io/docs/en/drivers/android-uiautomator2/)
- [XPath Best Practices](https://www.w3schools.com/xml/xpath_intro.asp)
- [Robot Framework Documentation](https://robotframework.org)

## Support

For issues with:
- **Appium Inspector:** Check [GitHub Issues](https://github.com/appium/appium-inspector/issues)
- **Element Locators:** Verify with Inspector tool first
- **Robot Framework:** Consult [RF Documentation](https://robotframework.org)