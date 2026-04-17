*** Settings ***
Library     Browser
Resource    ../data/login.resource
Resource    ../data/store.resource
Resource    ../locators/login.resource
Resource    ../locators/store.resource

Test Setup    Login To Service


*** Test Cases ***
Inspect Singular Item (Backpack)
    [Documentation]    Verify that the data of the backpack card is correct in the product page when clicked
    Click       ${SAUCELABS_BACKPACK_TEXT}
    Get Text    ${PRODUCT_DESCRIPTION}    contains    ${SAUCELABS_BACKPACK_DESC}
    Get Text    ${PRODUCT_PRICE}          contains    ${SAUCELABS_BACKPACK_PRICE}
    
Buy Singular Item
    [Documentation]    Buy a single item from the store
    Click    ${SAUCELABS_BACKPACK_BUTTON}
    Proceed To Checkout
    Enter Information
    Validate Order Information
    Return To Store And Logout

Verify Social Media Links
    [Documentation]    Verify that correct social media links in the footer
    ...                NOTE: This will not verify the social media sites themselves,
    ...                      just that the links are in the site.
    Click    ${TWITTER_LINK}
    Click    ${FACEBOOK_LINK}
    Click    ${LINKEDIN_LINK}

*** Keywords ***
Login To Service
    [Documentation]    Logs into the store.
    New Page     ${SAUCEDEMO_LINK}
    Fill Text    ${USERNAME_FIELD}    ${DEFAULT_USERNAME}
    Fill Text    ${PASSWORD_FIELD}    ${CORRECT_PASSWORD}
    Click        ${LOGIN_BUTTON}
    Get Text     body    contains     ${SWAG_LABS_TEXT}

Proceed To Checkout
    Click    ${SHOPPING_CART_LINK}
    Click    ${CHECKOUT_BUTTON}   

Enter Information
    [Documentation]    Enter user information in checkout
    Fill Text    ${CHECKOUT_FIRSTNAME}     ${FIRST_NAME}
    Fill Text    ${CHECKOUT_LASTNAME}      ${LAST_NAME} 
    Fill Text    ${CHECKOUT_POSTALCODE}    ${POSTAL_CODE}
    Click        ${CONTINUE_BUTTON}

Validate Order Information
    Get Element    ${PAYMENT_INFO_TEXT}
    Get Element    ${SHIPPING_INFO_TEXT}
    Get Element    ${PRICE_TOTAL_TEXT} 
    Get Element    ${SUMMARY_TOTAL_LABEL}

Return To Store And Logout
    Click    ${FINISH_BUTTON}
    Click    ${BACK_TO_PRODUCTS_BUTTON}
    Click    ${BURGER_MENU_BUTTON}
    Click    ${RESET_SIDEBAR_BUTTON}
    Click    ${LOGOUT_SIDEBAR_BUTTON}