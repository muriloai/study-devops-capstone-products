Feature: The product catalog service back-end
    As a Catalog Administrator
    I need a RESTful catalog service
    So that I can manage products in the e-commerce store

Background:
    Given the following products
        | name    | description    | price  | available | category   |
        | Hat     | Red fedora     | 59.95  | True      | CLOTHS     |
        | Shoes   | Running shoes  | 120.00 | True      | CLOTHS     |
        | Big Mac | 1/4 lb burger  | 5.99   | True      | FOOD       |
        | Sheets  | Cotton sheets  | 89.50  | False     | HOUSEWARES |

Scenario: Read a Product
    When I visit the "Home Page"
    And I set the "Name" to "Big Mac"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Big Mac" in the "Name" field
    When I copy the "Id" field
    And I press the "Clear" button
    Then the "Id" field should be empty
    And the "Name" field should be empty
    When I paste the "Id" field
    And I press the "Retrieve" button
    Then I should see the message "Success"
    And I should see "Big Mac" in the "Name" field
    And I should see "1/4 lb burger" in the "Description" field

Scenario: Update a Product
    When I visit the "Home Page"
    And I set the "Name" to "Big Mac"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "1/4 lb burger" in the "Description" field
    When I change "Description" to "Double patty burger"
    And I press the "Update" button
    Then I should see the message "Success"
    When I copy the "Id" field
    And I press the "Clear" button
    And I paste the "Id" field
    And I press the "Retrieve" button
    Then I should see the message "Success"
    And I should see "Double patty burger" in the "Description" field
    When I press the "Clear" button
    And I press the "Search" button
    Then I should see "Double patty burger" in the results

Scenario: Delete a Product
    When I visit the "Home Page"
    And I set the "Name" to "Big Mac"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Big Mac" in the "Name" field
    When I copy the "Id" field
    And I press the "Clear" button
    And I paste the "Id" field
    And I press the "Delete" button
    Then I should see the message "Product has been Deleted!"
    When I press the "Clear" button
    And I press the "Search" button
    Then I should not see "Big Mac" in the results

Scenario: List all Products
    When I visit the "Home Page"
    And I press the "Clear" button
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Hat" in the results
    And I should see "Shoes" in the results
    And I should see "Big Mac" in the results
    And I should see "Sheets" in the results

Scenario: Search a Product by Category
    When I visit the "Home Page"
    And I press the "Clear" button
    And I select "Food" in the "Category" dropdown
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Big Mac" in the results
    And I should not see "Hat" in the results
    And I should not see "Sheets" in the results

Scenario: Search a Product by Availability
    When I visit the "Home Page"
    And I select "True" in the "Available" dropdown
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Big Mac" in the results
    And I should not see "Sheets" in the results

Scenario: Search a Product by Name
    When I visit the "Home Page"
    And I set the "Name" to "Big Mac"
    And I press the "Search" button
    Then I should see the message "Success"
    And I should see "Big Mac" in the results
    And I should not see "Hat" in the results
