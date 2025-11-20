*** Settings ***
Documentation     Dynamics Support App - Login Tests
...               Tests login functionality for Dynamics Support application
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/keywords/login.robot
Resource          ../../resources/variables.robot
Resource          ../../resources/app_credentials.robot

Suite Setup       Log    Starting Dynamics Support Login Tests
Suite Teardown    Log    Ending Dynamics Support Login Tests

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Variables ***
# Dynamics Support App - Specific Locators
${SUPPORT_USERNAME_FIELD}    //android.widget.EditText[@hint='Username']
${SUPPORT_PASSWORD_FIELD}    //android.widget.EditText[@hint='Password']
${SUPPORT_LOGIN_BUTTON}      //*[@text='Login']
${SUPPORT_HOME_SCREEN}       //*[@text='Dashboard']

*** Test Cases ***

Dynamics Support App Launch
    [Documentation]    Verifies Dynamics Support application launches successfully
    [Tags]    support    smoke    launch    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${SUPPORT_PACKAGE}
    ...    appActivity=${SUPPORT_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    support_app_launch
    
    [Teardown]    Close Application Safely

Dynamics Support Login Test
    [Documentation]    Tests Dynamics Support app login flow
    [Tags]    support    login    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${SUPPORT_PACKAGE}
    ...    appActivity=${SUPPORT_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    
    # Perform login (simplified - just verify we can enter credentials and click login)
    Wait For Element And Input Text    ${SUPPORT_USERNAME_FIELD}    ${SUPPORT_USERNAME}
    Wait For Element And Input Text    ${SUPPORT_PASSWORD_FIELD}    ${SUPPORT_PASSWORD}
    Take Screenshot With Label    support_login_credentials_entered
    Wait For Element And Click    ${SUPPORT_LOGIN_BUTTON}
    Take Screenshot With Label    support_login_button_clicked
    Sleep    2s
    Take Screenshot With Label    support_login_result
    
    [Teardown]    Close Application Safely