#Data present in the login page
*** Variables ***
#Link for accessing the demo-site
${SAUCEDEMO_LINK}    https://www.saucedemo.com/
#Usernames
${STANDARD_USER}              standard_user
${LOCKED_OUT_USER}            locked_out_user
${PROBLEM_USER}               problem_user
${PERFORMANCE_GLITCH_USER}    performance_glitch_user
${ERROR_USER}                 error_user
${VISUAL_USER}                visual_user
#Set a default username to use in login
${DEFAULT_USERNAME}            ${STANDARD_USER}
#Passwords (same for all users)
${CORRECT_PASSWORD}    secret_sauce
#Swag labs text to verify successful login
${SWAG_LABS_TEXT}    Swag Labs

#Data for negative tests (where data is wrong on purpose)
${WRONG_USERNAME}   wrong_user
${WRONG_PASSWORD}   password
#Texts for the error messages when wrong data is given
${ERROR_MESSAGE_USERNAME_REQ}    Epic sadface: Username is required
${ERROR_MESSAGE_PASSWORD_REQ}    Epic sadface: Password is required
${ERROR_MESSAGE_AUTH_ERROR}      Epic sadface: Username and password do not match any user in this service
