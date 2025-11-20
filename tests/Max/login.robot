*** Settings ***
Documentation     Max App - Login Tests
...               Tests login functionality for Max application
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/keywords/login.robot
Resource          ../../resources/variables.robot
Resource          ../../resources/app_credentials.robot

Suite Setup       Log    Starting Max Login Tests
Suite Teardown    Log    Ending Max Login Tests

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Variables ***
# Max App - Specific Locators
${MAX_USERNAME_FIELD}        //android.widget.EditText[@hint='User Name']
${MAX_PASSWORD_FIELD}        //android.widget.EditText[@hint='Password']
${MAX_LOGIN_BUTTON}          //*[@text='Login']
${MAX_HOME_SCREEN}           //*[@text='Dashboard']

*** Test Cases ***

Max App Launch
    [Documentation]    Verifies Max application launches successfully
    [Tags]    max    smoke    launch    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${MAX_PACKAGE}
    ...    appActivity=${MAX_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    max_app_launch
    
    [Teardown]    Close Application Safely

Max Login Test
    [Documentation]    Tests Max app login flow
    [Tags]    max    login    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${MAX_PACKAGE}
    ...    appActivity=${MAX_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    
    # Perform login (simplified - just verify we can enter credentials and click login)
    Wait For Element And Input Text    ${MAX_USERNAME_FIELD}    ${MAX_USERNAME}
    Wait For Element And Input Text    ${MAX_PASSWORD_FIELD}    ${MAX_PASSWORD}
    Take Screenshot With Label    max_login_credentials_entered
    Wait For Element And Click    ${MAX_LOGIN_BUTTON}
    Take Screenshot With Label    max_login_button_clicked
    Sleep    2s
    Take Screenshot With Label    max_login_result
    
    [Teardown]    Close Application Safely