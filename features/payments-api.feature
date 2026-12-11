@api @payments
Feature: Payments API

  Partner apps take card payments for orders.

  Background:
    Given I am an authenticated partner app
    And an unpaid order totalling £36.00

  @BAPI-2 @smoke
  Scenario: A successful payment marks the order paid
    When I POST a valid Visa card payment for the order
    Then the response status is 200
    And the order status is "Paid"

  @BAPI-2
  Scenario: A declined card leaves the order unpaid
    When I POST a card payment the bank declines
    Then the response status is 402
    And the order status is "Unpaid"
