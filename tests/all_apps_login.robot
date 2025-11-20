*** Settings ***
Documentation     All Apps - Login Tests Suite
...               Master test suite for all application login tests
...               Tests login functionality across: Lucy, Leo, LeoPlus, Max, TimeEntry, DynamicsSupport

Library           AppiumLibrary
Resource          resources/keywords/common.robot
Resource          resources/keywords/login.robot
Resource          resources/variables.robot
Resource          resources/app_credentials.robot

Suite Setup       Log    Starting All Apps Login Test Suite
Suite Teardown    Log    Ending All Apps Login Test Suite

*** Test Cases ***

Run Lucy App Tests
    [Documentation]    Run all Lucy application tests
    [Tags]    lucy    regression
    Log    Running Lucy App Tests

Run Leo App Tests
    [Documentation]    Run all Leo application tests
    [Tags]    leo    regression
    Log    Running Leo App Tests

Run LeoPlus App Tests
    [Documentation]    Run all LeoPlus application tests
    [Tags]    leopplus    regression
    Log    Running LeoPlus App Tests

Run Max App Tests
    [Documentation]    Run all Max application tests
    [Tags]    max    regression
    Log    Running Max App Tests

Run TimeEntry App Tests
    [Documentation]    Run all TimeEntry application tests
    [Tags]    timeentry    regression
    Log    Running TimeEntry App Tests

Run DynamicsSupport App Tests
    [Documentation]    Run all Dynamics Support application tests
    [Tags]    support    regression
    Log    Running Dynamics Support App Tests