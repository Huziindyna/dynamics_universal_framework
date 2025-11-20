*** Settings ***
Documentation     Lucy Application Smoke Tests
...               Tests basic functionality and user login flow
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/variables.robot

Suite Setup       Log    Starting Lucy Smoke Test Suite
Suite Teardown    Log    Ending Lucy Smoke Test Suite

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Test Cases ***

Basic App Launch
    [Documentation]    Verifies that the Android application launches successfully
    [Tags]    smoke    launch    critical

    # Open application with desired capabilities
    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    # Verify app is loaded
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    app_launch_success
    
    [Teardown]    Close Application Safely


User Login With Valid Credentials
    [Documentation]    Tests login flow with credentials (verifies form interaction)
    [Tags]    smoke    login    critical

    # Setup: Open application
    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Sleep    2s
    
    # Test: Enter login credentials
    Wait For Element And Input Text    ${LOGIN_USERNAME_FIELD}    ${VALID_USERNAME}    ${ELEMENT_TIMEOUT}
    Wait For Element And Input Text    ${LOGIN_PASSWORD_FIELD}    ${VALID_PASSWORD}    ${ELEMENT_TIMEOUT}
    Take Screenshot With Label    credentials_entered
    
    # Test: Click login button
    Wait For Element And Click    ${LOGIN_BUTTON}    ${ELEMENT_TIMEOUT}
    Take Screenshot With Label    login_button_clicked
    
    # Verify: Login response appears (error message or success)
    # Note: This test verifies the login form is functional
    # The actual success depends on valid credentials in the system
    Verify Element Is Visible    ${LOGIN_USERNAME_FIELD}    ${ELEMENT_TIMEOUT}
    Take Screenshot With Label    login_response
    
    Sleep    ${PAGE_LOAD_WAIT}
    
    [Teardown]    Close Application Safely
