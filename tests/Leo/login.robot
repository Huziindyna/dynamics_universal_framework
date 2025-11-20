*** Settings ***
Documentation     Leo App - Login Tests
...               Tests login functionality for Leo application
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/keywords/login.robot
Resource          ../../resources/variables.robot
Resource          ../../resources/app_credentials.robot

Suite Setup       Log    Starting Leo Login Tests
Suite Teardown    Log    Ending Leo Login Tests

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Variables ***
# Leo App - Specific Locators
# Note: Update these locators based on actual Leo app UI
${LEO_USERNAME_FIELD}        //android.widget.EditText[@hint='Username']
${LEO_PASSWORD_FIELD}        //android.widget.EditText[@hint='Password']
${LEO_LOGIN_BUTTON}          //*[@text='Login']
${LEO_HOME_SCREEN}           //*[@text='Dashboard']

*** Test Cases ***

Leo App Launch
    [Documentation]    Verifies Leo application launches successfully
    [Tags]    leo    smoke    launch    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${LEO_PACKAGE}
    ...    appActivity=${LEO_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    leo_app_launch
    
    [Teardown]    Close Application Safely

Leo Login Test
    [Documentation]    Tests Leo app login flow
    [Tags]    leo    login    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${LEO_PACKAGE}
    ...    appActivity=${LEO_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    
    # Perform login (simplified - just verify we can enter credentials and click login)
    Wait For Element And Input Text    ${LEO_USERNAME_FIELD}    ${LEO_USERNAME}
    Wait For Element And Input Text    ${LEO_PASSWORD_FIELD}    ${LEO_PASSWORD}
    Take Screenshot With Label    leo_login_credentials_entered
    Wait For Element And Click    ${LEO_LOGIN_BUTTON}
    Take Screenshot With Label    leo_login_button_clicked
    Sleep    2s
    Take Screenshot With Label    leo_login_result
    
    [Teardown]    Close Application Safely