*** Variables ***

# ============================================================================
# App-Specific Credentials
# ============================================================================
${LUCY_USERNAME}             521613125
${LUCY_PASSWORD}             12345678

${LEO_USERNAME}              osama
${LEO_PASSWORD}              1234567

${LEOPLUS_USERNAME}          aditya
${LEOPLUS_PASSWORD}          123456

${MAX_USERNAME}              plumbing
${MAX_PASSWORD}              123456789

${TIMEENTRY_USERNAME}        aditya
${TIMEENTRY_PASSWORD}        1234567

${SUPPORT_USERNAME}          osama
${SUPPORT_PASSWORD}          1234567

# ============================================================================
# App Package & Activity Information
# ============================================================================
# Lucy App (DynamicsPlus Customer)
${LUCY_PACKAGE}              com.dynamicspluscustomer
${LUCY_ACTIVITY}             .MainActivity

# Leo App (DynamicsPlus Resource)
${LEO_PACKAGE}               com.dynamicsplusresource
${LEO_ACTIVITY}              .MainActivity

# LeoPlus App (DynamicsPlus Supervisor)
${LEOPLUS_PACKAGE}           com.dynamicsplussupervisor
${LEOPLUS_ACTIVITY}          .MainActivity

# Max App (DynamicsPlus Vendor)
${MAX_PACKAGE}               com.dynamicsplusvendor
${MAX_ACTIVITY}              .MainActivity

# TimeEntry App (Not on emulator - using placeholder)
${TIMEENTRY_PACKAGE}         com.dynamics.timeentry
${TIMEENTRY_ACTIVITY}        .MainActivity

# Dynamics Support App (DynamicsPlus Support)
${SUPPORT_PACKAGE}           com.dynamicsplussupport
${SUPPORT_ACTIVITY}          .MainActivity

# ============================================================================
# Common Timeout Configuration
# ============================================================================
${APP_LOAD_TIMEOUT}          5s
${ELEMENT_TIMEOUT}           15s
${LOGIN_TIMEOUT}             20s
${PAGE_LOAD_WAIT}            3s

# ============================================================================
# Appium Configuration
# ============================================================================
${APPIUM_SERVER_URL}         http://localhost:4723
${PLATFORM_NAME}             Android
${DEVICE_NAME}               emulator-5554
${AUTOMATION_NAME}           UiAutomator2
${AUTO_GRANT_PERMISSIONS}    true
${NEW_COMMAND_TIMEOUT}       60