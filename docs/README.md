# Dynamics Universal Framework

A comprehensive test automation framework for mobile application testing using Robot Framework and Appium.

## Overview

This framework provides automated testing capabilities for the Dynamics mobile applications (Lucy, Leo, Max, etc.) on Android devices using the Appium test automation server.

## Project Structure

```
dynamics_universal_framework/
├── 📚 docs/                       # Documentation
│   ├── README.md                  # This file
│   ├── QUICK_REFERENCE.md         # Quick start commands
│   ├── INSPECTOR_SETUP.md         # Debugging guide
│   ├── COMPLETION_REPORT.md       # Refactoring report
│   └── REFACTORING_SUMMARY.md     # Project summary
├── 🔧 tools/                      # Development tools
│   ├── inspector/                 # Appium Inspector tools
│   │   ├── config.json            # Inspector configuration
│   │   ├── setup.ps1              # Interactive setup
│   │   ├── start.bat              # Windows launcher
│   │   └── start.sh               # Linux launcher
│   └── locators/                  # Element locator tools
│       ├── finder.py              # Locator scanner
│       └── home_screen_scanner.py # Home screen scanner
├── 📊 results/                    # Test results & reports
│   ├── output.xml                 # Test output
│   ├── report.html                # Test report
│   ├── log.html                   # Detailed logs
│   ├── locator_findings.json      # Locator scan results
│   └── *.png                      # Test screenshots
├── 📦 apps/                       # APK files for mobile applications
│   ├── dynamicsSupport.apk
│   ├── Leo.apk
│   ├── LeoPlus.apk
│   ├── Lucy.apk
│   ├── Max.apk
│   └── TimeEntry.apk
├── ⚙️  config/                    # Configuration files
│   └── android_caps.json          # Android capabilities
├── 📋 resources/                  # Test resources
│   ├── keywords/
│   │   └── common.robot           # Reusable keywords
│   └── variables.robot            # Global variables and locators
├── 🧪 tests/                      # Test suites
│   └── Lucy/
│       └── smoke.robot            # Lucy smoke tests
├── 🚀 .github/workflows/
│   └── test.yml                   # GitHub Actions CI/CD
├── requirements.txt               # Python dependencies
├── .venv/                         # Virtual environment
└── .gitignore
```

## Prerequisites

### System Requirements
- Python 3.8 or higher
- Node.js (for Appium server)
- Android SDK or emulator
- Appium server 2.0+

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd dynamics_universal_framework
   ```

2. **Create and activate virtual environment**
   ```bash
   python -m venv .venv
   # On Windows
   .venv\Scripts\activate
   # On macOS/Linux
   source .venv/bin/activate
   ```

3. **Install Python dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Install Appium Server (global)**
   ```bash
   npm install -g appium
   ```

5. **Install Appium drivers and plugins**
   ```bash
   appium driver install uiautomator2
   ```

## Configuration

### Appium Server

Start the Appium server:
```bash
appium
```

The server will run on `http://localhost:4723` by default.

### Variables Configuration

Update desired capabilities and test credentials in `resources/variables.robot`:

```robot
${APPIUM_SERVER_URL}         http://localhost:4723
${DEVICE_NAME}               emulator-5554
${VALID_USERNAME}            your_username
${VALID_PASSWORD}            your_password
```

## Running Tests

### Run All Tests
```bash
robot tests/
```

### Run Specific Test Suite
```bash
robot tests/Lucy/smoke.robot
```

### Run Tests with Specific Tags
```bash
robot --include smoke tests/
robot --include login tests/
```

### Generate Reports
```bash
robot --outputdir results/ tests/
```

## Test Structure

### Smoke Tests (`tests/Lucy/smoke.robot`)

**Test Cases:**
1. **Basic App Launch** - Verifies application launches successfully
2. **User Login With Valid Credentials** - Tests login with valid credentials

**Tags:**
- `smoke` - Smoke test suite
- `login` - Login-related tests
- `critical` - Critical functionality tests

## Keywords

### Common Keywords (`resources/keywords/common.robot`)

#### Application Management
- `Open Application With Desired Capabilities` - Opens app with custom capabilities
- `Close Application Safely` - Safely closes the application

#### Element Interaction
- `Wait For Element And Click` - Waits for element and clicks
- `Wait For Element And Input Text` - Waits for element and enters text

#### Verification
- `Verify Element Is Visible` - Checks element visibility
- `Verify Element Is Not Visible` - Checks element is not visible

#### Utility
- `Take Screenshot With Label` - Takes labeled screenshots
- `Get Current Activity` - Gets current app activity

## Best Practices Applied

### Code Organization
- ✅ Separated variables into dedicated file
- ✅ Centralized keywords for reusability
- ✅ Organized resources in meaningful directories
- ✅ Clear separation of concerns

### Documentation
- ✅ Comprehensive docstrings for all keywords
- ✅ Well-structured test cases with clear intentions
- ✅ Tag-based test organization
- ✅ Detailed README with setup instructions

### Test Design
- ✅ Atomic test cases (single responsibility)
- ✅ Descriptive test names
- ✅ Proper setup and teardown
- ✅ Screenshot capture on failures

### Error Handling
- ✅ Explicit waits with timeouts
- ✅ Safe teardown cleanup
- ✅ Meaningful error messages

### Configuration Management
- ✅ Environment-specific variables
- ✅ Configurable timeouts
- ✅ Centralized credentials (use environment variables in production)

## CI/CD Integration

For GitHub Actions, create `.github/workflows/test.yml`:

```yaml
name: Robot Framework Tests
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Set up Python
        uses: actions/setup-python@v2
        with:
          python-version: 3.9
      - name: Install dependencies
        run: pip install -r requirements.txt
      - name: Run tests
        run: robot tests/
```

## Troubleshooting

### Appium Server Not Running
```bash
# Check if port 4723 is in use
netstat -ano | findstr :4723
# Kill process if needed
taskkill /PID <PID> /F
```

### Element Not Found
- Verify element XPath/locator is correct
- Increase timeout value if element loads slowly
- Check if app navigation changed

### Permission Errors
- Grant necessary permissions in app settings
- Set `autoGrantPermissions=true` in desired capabilities

## Contributing

1. Create feature branches for new tests
2. Follow naming conventions: `feature_test.robot`
3. Add comprehensive documentation
4. Run tests locally before committing
5. Update README with any new features

## Maintenance

- Review and update locators periodically
- Monitor test execution times
- Archive old test reports
- Keep dependencies updated
- Document known issues

## Resources

- [Robot Framework Documentation](https://robotframework.org)
- [Appium Documentation](http://appium.io)
- [AppiumLibrary](https://github.com/robotframework/AppiumLibrary)

## License

[Specify your license]

## Support

For issues or questions, please contact the team or create an issue in the repository.