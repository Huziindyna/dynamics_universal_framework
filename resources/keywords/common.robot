*** Settings ***
Library           AppiumLibrary
Library           Collections
Library           String

*** Keywords ***

# ============================================================================
# Application Management Keywords
# ============================================================================

Open Application With Desired Capabilities
    [Documentation]    Opens the application using provided desired capabilities dictionary
    [Arguments]    ${appium_url}    &{desired_caps}
    AppiumLibrary.Open Application    ${appium_url}    &{desired_caps}

Close Application Safely
    [Documentation]    Safely closes the application with error handling
    [Tags]    cleanup
    Run Keyword And Ignore Error    AppiumLibrary.Close Application

# ============================================================================
# Element Interaction Keywords
# ============================================================================

Wait For Element And Click
    [Documentation]    Waits for element presence and clicks it
    [Arguments]    ${locator}    ${timeout}=10s
    [Tags]    interaction
    Wait Until Page Contains Element    ${locator}    ${timeout}
    Click Element    ${locator}

Wait For Element And Input Text
    [Documentation]    Waits for element presence and enters text
    [Arguments]    ${locator}    ${text}    ${timeout}=10s
    [Tags]    interaction
    Wait Until Page Contains Element    ${locator}    ${timeout}
    Input Text    ${locator}    ${text}

# ============================================================================
# Verification Keywords
# ============================================================================

Verify Element Is Visible
    [Documentation]    Verifies that an element is visible on the screen
    [Arguments]    ${locator}    ${timeout}=10s
    [Tags]    verification
    Wait Until Page Contains Element    ${locator}    ${timeout}
    Element Should Be Visible    ${locator}

Verify Element Is Not Visible
    [Documentation]    Verifies that an element is not visible on the screen
    [Arguments]    ${locator}
    [Tags]    verification
    Element Should Not Be Visible    ${locator}

# ============================================================================
# Utility Keywords
# ============================================================================

Take Screenshot With Label
    [Documentation]    Takes a screenshot with a custom label for reporting
    [Arguments]    ${label}
    [Tags]    utility
    Capture Page Screenshot    ${label}.png

Get Current Activity
    [Documentation]    Gets the current activity of the application
    [Tags]    utility
    ${activity}=    Get Activity
    RETURN    ${activity}