*** Variables ***

# ============================================================================
# Appium Server Configuration
# ============================================================================
${APPIUM_SERVER_URL}         http://localhost:4723

# ============================================================================
# Platform Configuration
# ============================================================================
${PLATFORM_NAME}             Android
${DEVICE_NAME}               emulator-5554
${AUTOMATION_NAME}           UiAutomator2

# ============================================================================
# Application Configuration
# ============================================================================
${APP_PACKAGE}               com.dynamicsplusresource
${APP_ACTIVITY}              .MainActivity
${AUTO_GRANT_PERMISSIONS}    true
${NEW_COMMAND_TIMEOUT}       60

# ============================================================================
# Timeout Configuration
# ============================================================================
${APP_LOAD_TIMEOUT}          5s
${ELEMENT_TIMEOUT}           15s
${IMPLICIT_WAIT}             5s
${PAGE_LOAD_WAIT}            3s

# ============================================================================
# Test Credentials
# ============================================================================
${VALID_USERNAME}            osama
${VALID_PASSWORD}            1234567
${INVALID_USERNAME}          invalid_user
${INVALID_PASSWORD}          wrong_password

# ============================================================================
# UI Element Locators - Login Screen
# ============================================================================
${LOGIN_USERNAME_FIELD}      //android.widget.EditText[@text='Username']
${LOGIN_PASSWORD_FIELD}      //android.widget.EditText[@text='Password']
${LOGIN_BUTTON}              //android.view.ViewGroup[@content-desc='Login']

# ============================================================================
# UI Element Locators - Home Screen
# ============================================================================
${HOME_SCREEN}               //android.widget.Button[@resource-id='com.dynamicsplusresource:id/home']
${LOGOUT_BUTTON}             //android.widget.Button[@resource-id='com.dynamicsplusresource:id/logout_btn']

# ============================================================================
# Common Messages
# ============================================================================
${ERROR_ELEMENT_NOT_FOUND}   Element not found: 
${ERROR_TIMEOUT}             Operation timed out
${SUCCESS_LOGIN_MESSAGE}     Login successful