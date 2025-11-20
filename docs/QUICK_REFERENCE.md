# Quick Reference Guide

## Quick Start

### 1. Setup (First Time Only)
```powershell
# Clone/navigate to project
cd dynamics_universal_framework

# Create virtual environment
python -m venv .venv
.venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Install Appium globally
npm install -g appium appium-inspector
appium driver install uiautomator2
```

### 2. Start Services
```powershell
# Terminal 1: Appium Server
appium

# Terminal 2: Android Emulator (in another terminal)
emulator -avd emulator-5554

# Terminal 3: Run Tests
python -m robot tests/Lucy/smoke.robot
```

---

## Common Commands

### Run Tests
```powershell
# All tests
robot tests/

# Specific suite
robot tests/Lucy/smoke.robot

# By tag
robot --include smoke tests/
robot --include login tests/

# With custom timeout
robot --variable ELEMENT_TIMEOUT:20s tests/

# Generate reports
robot --outputdir results/ tests/
```

### Debug & Inspect
```powershell
# Find element locators
python find_locators.py

# Scan home screen after login
python find_home_screen.py

# Start Appium Inspector
appium-inspector

# Interactive setup
.\setup-inspector.ps1
```

### Check Services
```powershell
# Check Appium Server running
netstat -ano | findstr :4723

# Check connected devices
adb devices

# List emulators
emulator -list-avds

# Install app on emulator
adb install apps/Lucy.apk
```

---

## File Locations

| Purpose | File |
|---------|------|
| Test Cases | `tests/Lucy/smoke.robot` |
| Keywords | `resources/keywords/common.robot` |
| Variables | `resources/variables.robot` |
| Configuration | `appium-inspector-config.json` |
| CI/CD | `.github/workflows/test.yml` |
| Dependencies | `requirements.txt` |
| Documentation | `README.md`, `INSPECTOR_SETUP.md` |
| APK Files | `apps/` |

---

## Key Variables

```robot
# Appium
${APPIUM_SERVER_URL}         http://localhost:4723
${ELEMENT_TIMEOUT}           15s
${APP_LOAD_TIMEOUT}          5s

# App
${APP_PACKAGE}               com.dynamicsplusresource
${APP_ACTIVITY}              .MainActivity

# Credentials
${VALID_USERNAME}            osama
${VALID_PASSWORD}            12345678

# Elements
${LOGIN_USERNAME_FIELD}      //android.widget.EditText[@text='Username']
${LOGIN_PASSWORD_FIELD}      //android.widget.EditText[@text='Password']
${LOGIN_BUTTON}              //android.view.ViewGroup[@content-desc='Login']
```

---

## Reusable Keywords

```robot
# Open and close apps
Open Application With Desired Capabilities    ${url}    &{caps}
Close Application Safely

# Element interaction
Wait For Element And Click                     ${locator}    ${timeout}
Wait For Element And Input Text               ${locator}    ${text}    ${timeout}

# Verification
Verify Element Is Visible                      ${locator}    ${timeout}
Verify Element Is Not Visible                  ${locator}

# Utilities
Take Screenshot With Label                     ${label}
Get Current Activity
```

---

## Troubleshooting

### Problem: Port 4723 in use
```powershell
netstat -ano | findstr :4723
taskkill /PID <PID> /F
appium
```

### Problem: Element not found
- Increase `${ELEMENT_TIMEOUT}` in `resources/variables.robot`
- Run `python find_locators.py` to verify locators
- Check app navigation with Appium Inspector

### Problem: Emulator not connecting
```powershell
adb devices
# If device not listed, restart adb
adb kill-server
adb start-server
```

### Problem: App not installing
```powershell
# Check if already installed
adb shell pm list packages | findstr dynamics

# Uninstall and reinstall
adb uninstall com.dynamicsplusresource
adb install apps/Lucy.apk
```

---

## File Structure

```
dynamics_universal_framework/
├── apps/                      # APK files
├── config/                    # Configuration
├── resources/
│   ├── keywords/common.robot  # Reusable keywords
│   └── variables.robot        # Configuration variables
├── tests/Lucy/
│   └── smoke.robot            # Test suite
├── .github/workflows/
│   └── test.yml              # CI/CD
├── README.md                  # Full documentation
├── REFACTORING_SUMMARY.md     # Project summary
├── INSPECTOR_SETUP.md         # Debug guide
├── requirements.txt           # Dependencies
├── find_locators.py           # Locator scanner
└── find_home_screen.py        # Home screen scanner
```

---

## Test Results Location

After running tests, find results in:

```
e:\WorkSpace\dynamics_universal_framework\
├── output.xml                 # Raw test output
├── report.html                # Test report
├── log.html                   # Detailed logs
├── locator_findings.json      # Locator scan results
└── results/                   # All results (if using --outputdir)
```

---

## Environment Variables

### For Custom Appium Server
```powershell
# Modify in resources/variables.robot
${APPIUM_SERVER_URL}         http://custom-host:custom-port
```

### For Different Device
```powershell
# Modify in resources/variables.robot
${DEVICE_NAME}               your-emulator-name
```

### For Different App
```powershell
# Modify in resources/variables.robot
${APP_PACKAGE}               com.your.package
${APP_ACTIVITY}              .YourActivity
```

---

## Common Edits

### Add New Test Case
1. Open `tests/Lucy/smoke.robot`
2. Add new test in Test Cases section
3. Use existing keywords from `resources/keywords/common.robot`
4. Update `resources/variables.robot` if needed with new locators

### Add New Keyword
1. Open `resources/keywords/common.robot`
2. Add keyword with documentation and tags
3. Import in test file: `Resource  ../../resources/keywords/common.robot`
4. Use in tests

### Update Element Locators
1. Run `python find_locators.py`
2. Copy new XPath from output
3. Update in `resources/variables.robot`
4. Re-run tests

---

## Performance Tips

### Optimize Test Execution
- Run tests in parallel: `robot --outputdir results/ --processes 4 tests/`
- Skip slow tests during development: `robot --exclude slow tests/`
- Run by tag: `robot --include smoke tests/`

### Reduce Waiting Time
- Decrease `${ELEMENT_TIMEOUT}` if elements appear quickly
- Add explicit waits only where needed
- Use `Sleep` strategically between app transitions

### Better Debugging
- Take screenshots strategically
- Use unique test names for easy identification
- Check log.html for detailed execution flow

---

## Quick Test Examples

### Basic Test
```robot
Basic Test Case
    Open Application With Desired Capabilities    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    test_screenshot
    
    [Teardown]    Close Application Safely
```

### Interaction Test
```robot
Interaction Test
    [Teardown]    Close Application Safely
    
    Open Application With Desired Capabilities    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    
    Wait For Element And Input Text    ${FIELD_LOCATOR}    test_input
    Wait For Element And Click         ${BUTTON_LOCATOR}
    Verify Element Is Visible          ${RESULT_LOCATOR}
```

---

## Support & Resources

- Full docs: `README.md`
- Debugging: `INSPECTOR_SETUP.md`
- Project summary: `REFACTORING_SUMMARY.md`
- Robot Framework: https://robotframework.org
- Appium: http://appium.io

---

**Last Updated**: November 20, 2025
**Framework**: Robot Framework + Appium
**Python Version**: 3.8+
**Status**: Production Ready ✅