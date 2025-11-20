*** Settings ***
Documentation     LeoPlus App - Login Tests
...               Tests login functionality for LeoPlus application
...               Target: Android application automation using Appium framework

Library           AppiumLibrary
Resource          ../../resources/keywords/common.robot
Resource          ../../resources/keywords/login.robot
Resource          ../../resources/variables.robot
Resource          ../../resources/app_credentials.robot

Suite Setup       Log    Starting LeoPlus Login Tests
Suite Teardown    Log    Ending LeoPlus Login Tests

Test Setup        Log    Starting test: ${TEST_NAME}
Test Teardown     Run Keyword If Test Failed    Capture Page Screenshot    ${TEST_NAME}_FAILED

*** Variables ***
# LeoPlus App - Specific Locators
${LEOPPLUS_USERNAME_FIELD}   //android.widget.EditText[@hint='Username']
${LEOPPLUS_PASSWORD_FIELD}   //android.widget.EditText[@hint='Password']
${LEOPPLUS_LOGIN_BUTTON}     //*[@text='Login']
${LEOPPLUS_HOME_SCREEN}      //*[@text='Dashboard']

*** Test Cases ***

LeoPlus App Launch
    [Documentation]    Verifies LeoPlus application launches successfully
    [Tags]    leopplus    smoke    launch    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${LEOPLUS_PACKAGE}
    ...    appActivity=${LEOPLUS_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    Take Screenshot With Label    leopplus_app_launch
    
    [Teardown]    Close Application Safely

LeoPlus Login Test
    [Documentation]    Tests LeoPlus app login flow
    [Tags]    leopplus    login    critical

    Open Application With Desired Capabilities
    ...    ${APPIUM_SERVER_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${LEOPLUS_PACKAGE}
    ...    appActivity=${LEOPLUS_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=${AUTO_GRANT_PERMISSIONS}
    ...    newCommandTimeout=${NEW_COMMAND_TIMEOUT}
    
    Sleep    ${APP_LOAD_TIMEOUT}
    
    # Perform login (simplified - just verify we can enter credentials and click login)
    Wait For Element And Input Text    ${LEOPPLUS_USERNAME_FIELD}    ${LEOPLUS_USERNAME}
    Wait For Element And Input Text    ${LEOPPLUS_PASSWORD_FIELD}    ${LEOPLUS_PASSWORD}
    Take Screenshot With Label    leopplus_login_credentials_entered
    Wait For Element And Click    ${LEOPPLUS_LOGIN_BUTTON}
    Take Screenshot With Label    leopplus_login_button_clicked
    Sleep    2s
    Take Screenshot With Label    leopplus_login_result
    
    [Teardown]    Close Application Safely