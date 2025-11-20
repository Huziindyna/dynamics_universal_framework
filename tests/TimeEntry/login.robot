*** Settings ***
Documentation     TimeEntry App - Login Tests
...               Tests login functionality for TimeEntry application
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/keywords/login.robot
Resource          ../../resources/variables.robot
Resource          ../../resources/app_credentials.robot

Suite Setup       Log    Starting TimeEntry Login Tests
Suite Teardown    Log    Ending TimeEntry Login Tests

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Variables ***
# TimeEntry App - Specific Locators
${TIMEENTRY_USERNAME_FIELD}  //android.widget.EditText[@hint='Employee ID']
${TIMEENTRY_PASSWORD_FIELD}  //android.widget.EditText[@hint='PIN']
${TIMEENTRY_LOGIN_BUTTON}    //android.widget.Button[@text='Clock In']
${TIMEENTRY_HOME_SCREEN}     //android.widget.TextView[@text='Time Entry']

*** Test Cases ***

TimeEntry App Launch
    [Documentation]    Verifies TimeEntry application launches successfully
    [Tags]    timeentry    smoke    launch    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${TIMEENTRY_PACKAGE}
    ...    appActivity=${TIMEENTRY_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    timeentry_app_launch
    
    [Teardown]    Close Application Safely

TimeEntry Login Test
    [Documentation]    Tests TimeEntry app login flow
    [Tags]    timeentry    login    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${TIMEENTRY_PACKAGE}
    ...    appActivity=${TIMEENTRY_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    
    # Perform login
    Complete Login Flow
    ...    ${TIMEENTRY_USERNAME_FIELD}
    ...    ${TIMEENTRY_PASSWORD_FIELD}
    ...    ${TIMEENTRY_LOGIN_BUTTON}
    ...    ${TIMEENTRY_HOME_SCREEN}
    ...    ${TIMEENTRY_USERNAME}
    ...    ${TIMEENTRY_PASSWORD}
    
    [Teardown]    Close Application Safely