*** Settings ***
Library     Browser
Resource    ../data/login.resource
Resource    ../locators/login.resource
#Open the page in test setup since it is same for all test cases
Test Setup    New Page     https://www.saucedemo.com/

*** Test Cases ***
Login (Positive)
    [Documentation]    Logs into the store. Happy day-scenario
    Fill Text    ${USERNAME_FIELD}    ${STANDARD_USER}
    Fill Text    ${PASSWORD_FIELD}    ${CORRECT_PASSWORD}
    Click        ${LOGIN_BUTTON}
    Get Text     body    contains     ${SWAG_LABS_TEXT}

Login (Negative)
    [Documentation]    Make sure you are not let into the store with wrong input
    Fill Text    ${USERNAME_FIELD}    ${WRONG_USERNAME}
    Fill Text    ${PASSWORD_FIELD}    ${WRONG_PASSWORD}
    Click        ${LOGIN_BUTTON}
    Get Text     body    contains     ${ERROR_MESSAGE_AUTH_ERROR} 