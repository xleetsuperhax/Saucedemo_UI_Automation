*** Variables ***
#Locators for products
${SAUCELABS_BACKPACK_BUTTON}    id=add-to-cart-sauce-labs-backpack
#Locators for checkout (yyour information)
${CHECKOUT_FIRSTNAME}     id=first-name 
${CHECKOUT_LASTNAME}      id=last-name  
${CHECKOUT_POSTALCODE}    id=postal-code
${CONTINUE_BUTTON}        id=continue
#Locators for checkout (Overview)
${SUMMARY_TOTAL_LABEL}        css=.summary_total_label
${SHOPPING_CART_LINK}         css=.shopping_cart_link
${CHECKOUT_BUTTON}            id=checkout
${FINISH_BUTTON}              id=finish
${BACK_TO_PRODUCTS_BUTTON}    id=back-to-products
#Burger-menu related locators
${BURGER_MENU_BUTTON}         id=react-burger-menu-btn
${RESET_SIDEBAR_BUTTON}       id=reset_sidebar_link
${LOGOUT_SIDEBAR_BUTTON}      id=logout_sidebar_link
#Product page related locators
${PRODUCT_DESCRIPTION}        [data-test="inventory-item-desc"]
${PRODUCT_PRICE}              [data-test="inventory-item-price"]
${SAUCELABS_BACKPACK_TEXT}    [data-test="inventory-item-name"] >> text=Sauce Labs Backpack
