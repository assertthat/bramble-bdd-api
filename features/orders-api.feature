@api @orders
Feature: Orders API

  Partner apps create Bramble & Co. orders with a single call.

  Background:
    Given I am an authenticated partner app

  @BAPI-1 @smoke
  Scenario: A valid basket creates an order
    When I POST a basket with 2 "Linen tea towel" to /orders
    Then the response status is 201
    And the response contains an order id

  @BAPI-1
  Scenario: An empty basket is rejected
    When I POST an empty basket to /orders
    Then the response status is 400
    And the error says "Basket is empty"

  @BAPI-1
  Scenario: An unknown product is rejected
    When I POST a basket with 1 "Mystery mug" to /orders
    Then the response status is 404
