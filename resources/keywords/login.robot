*** Settings ***
Library           AppiumLibrary
Library           Collections
Library           String

*** Keywords ***

# ============================================================================
# Login Flow Keywords
# ============================================================================

Wait For Login Screen
    [Documentation]    Waits for login screen to appear
    [Arguments]    ${username_locator}    ${timeout}=15s
    [Tags]    login    wait
    Wait Until Page Contains Element    ${username_locator}    ${timeout}
    Sleep    1s

Enter Login Credentials
    [Documentation]    Enters username and password
    [Arguments]    ${username_locator}    ${password_locator}    ${username}    ${password}
    [Tags]    login    input
    Input Text    ${username_locator}    ${username}
    Input Text    ${password_locator}    ${password}

Click Login Button
    [Documentation]    Clicks the login button
    [Arguments]    ${login_button_locator}
    [Tags]    login    click
    Click Element    ${login_button_locator}

Wait For Login Result
    [Documentation]    Waits for login to complete (success or error)
    [Arguments]    ${result_element_locator}    ${timeout}=20s
    [Tags]    login    wait
    Wait Until Page Contains Element    ${result_element_locator}    ${timeout}
    Sleep    1s

Complete Login Flow
    [Documentation]    Performs complete login: waits for screen, enters creds, clicks button, waits for result
    [Arguments]    ${username_locator}    ${password_locator}    ${login_button_locator}    ${result_locator}    ${username}    ${password}
    [Tags]    login    full
    Wait For Login Screen    ${username_locator}
    Enter Login Credentials    ${username_locator}    ${password_locator}    ${username}    ${password}
    Take Screenshot With Label    login_credentials_entered
    Click Login Button    ${login_button_locator}
    Take Screenshot With Label    login_button_clicked
    Wait For Login Result    ${result_locator}
    Take Screenshot With Label    login_result

# ============================================================================
# Utility Keywords
# ============================================================================

Verify Login Success Message
    [Documentation]    Verifies success message appears
    [Arguments]    ${success_element}
    [Tags]    login    verify
    Wait Until Page Contains Element    ${success_element}    15s
    Element Should Be Visible    ${success_element}

Verify Login Error Message
    [Documentation]    Verifies error message appears
    [Arguments]    ${error_message_text}
    [Tags]    login    verify
    Wait Until Page Contains    ${error_message_text}    15s