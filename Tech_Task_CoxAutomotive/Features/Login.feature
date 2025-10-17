Feature: LoginWithValidCredentials



Scenario: Successful Login
	Given I have accessed the Sauce Demo Login Page
	When I enter the login username and password details
	And I click login Button
	Then I should Navigate to the Product Page


Scenario: Add Multiple Item in Cart
Given I have accessed the Sauce Demo Login Page
	When I enter the login username and password details
	And I click login Button
	When I add the following products
	| productName                       |
	| Sauce Labs Backpack               |
	| Sauce Labs Bolt T-Shirt           |
	And I Click on the Shopping Cart to view the Basket
	Then confirm the total number of products in the basket is 2


Scenario: Checkout Flow
Given I have accessed the Sauce Demo Login Page
	When I enter the login username and password details
	And I click login Button
	When I add the following products
	| productName                       |
	| Sauce Labs Backpack               |
	| Sauce Labs Bolt T-Shirt           |
	And I Click on the Shopping Cart to view the Basket
	Then confirm the total number of products in the basket is 2
	And I Click Checkout Button
	Then Confirm i am on the Checkout Page
	And I Enter the Checkout Information
    |FNAME|LNAME|ZIPCODE|
    |John |Doe  |M2 6XS|
   And Click On the Continue Button
   Then Confirm I am on Checkout Overview Page
   Then Confirm the total number of products in the Checkout is 2
   And Click Finish Button
   Then Confirm the Order is Complete
   And Logout.

  Scenario: Unsuccesful Login 
  Given I have accessed the Sauce Demo Login Page
  When I enter an InValid login username and InValid password details
  And  I click login Button
  Then I Confirm the Error Message Displayed

