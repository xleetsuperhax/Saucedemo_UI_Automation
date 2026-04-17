# The site and my plan going into the exercise
The saucedemo-site is a simulation of a small web-store. You can add items to a cart and go through a small mock-checkout process. There are multiple profiles that you can log into the store from and it will modify the site in some ways, thus producing different results from any tests you might create.

For this excericse, I wanted to focus on key features and ensure that flows critical for the business are verified. Specifically, I focused on :
- Ordering of an item (entire flow)
- Inspection of an item
- Verification of social media links 
- Login flow, since verifying it is a critical part of the overall user journey

**Note:** I wanted to divide tests based on the view, so there are two test files, one for login and one for the actual page. (readme takes this into account)


# Test design
Below I will list the tests I decided to implement and a small reasoning of what they do and why they were included. For each test there will be a **what** and a **why**-section discussing the choices I made.
## Inside tests/login.robot
1. Login (Positive)

    **What:** Inputs the correct username, password, clicks on login and verifies that main page of the store is visible

    **Why:** Critical for functionality of the entire store, if the store cannot be logged into, any features after that are null. Thus needs to be tested. The same positive flow will be used in subsequent tests that go further into the application

2. Login (Negative)

    **What:** Inputs the incorrect username, password, clicks on login and verifies that the correct error message is displayed.

     **Why:** Verifying that proper errors are given when incorrect information is given in specific configurations
## Inside tests/store.robot
3. Inspect a singular item (Backpack)

    **What:** This test will: 
    - Open the product page via the text in the card
    - Make sure that the product description is the correct one for the product
    - Make sure that the product price is the correct one for the product

    **Why:** It is important to verify that the data of an item in the store remains the same. 
4. Buy a singular item

    **What:** Goes through the entire flow of buying an item.
    - Login
    - Adding to cart
    - Proceeding to checkout
    - Checking out
    - Verifying successful order
    - Resetting App State
    - Logging out

    **Why:** The main functionality of the site. Most important from viewpoint of verification.
5. Verify social media links
    
   **What:**  The test will click the social media icons in the footer and make sure that they can be clicked on the site.

    **Why:** Since this is a webstore, social media links need to work as they are essential for visibility.

