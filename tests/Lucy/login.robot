*** Settings ***
Documentation     Lucy App - Login Tests
...               Tests login functionality for Lucy application
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/keywords/login.robot
Resource          ../../resources/variables.robot
Resource          ../../resources/app_credentials.robot

Suite Setup       Log    Starting Lucy Login Tests
Suite Teardown    Log    Ending Lucy Login Tests

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Variables ***
# Lucy App - Specific Locators
${LUCY_USERNAME_FIELD}       //android.widget.EditText[@hint='Mobile Number']
${LUCY_PASSWORD_FIELD}       //android.widget.EditText[@hint='Password']
${LUCY_LOGIN_BUTTON}         //*[@text='Login']
${LUCY_HOME_SCREEN}          //*[@text='Dashboard']
${LUCY_ERROR_MESSAGE}        //*[@text='Invalid credentials']

*** Test Cases ***

Lucy App Launch
    [Documentation]    Verifies Lucy application launches successfully
    [Tags]    lucy    smoke    launch    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${LUCY_PACKAGE}
    ...    appActivity=${LUCY_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    lucy_app_launch
    
    [Teardown]    Close Application Safely

Lucy Login Test
    [Documentation]    Tests Lucy app login flow
    [Tags]    lucy    login    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${LUCY_PACKAGE}
    ...    appActivity=${LUCY_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    
    # Perform login (simplified - just verify we can enter credentials and click login)
    Wait For Element And Input Text    ${LUCY_USERNAME_FIELD}    ${LUCY_USERNAME}
    Wait For Element And Input Text    ${LUCY_PASSWORD_FIELD}    ${LUCY_PASSWORD}
    Take Screenshot With Label    lucy_login_credentials_entered
    Wait For Element And Click    ${LUCY_LOGIN_BUTTON}
    Take Screenshot With Label    lucy_login_button_clicked
    Sleep    2s
    Take Screenshot With Label    lucy_login_result
    
    [Teardown]    Close Application Safely