@api @stock
Feature: Stock API

  Partner apps read live stock levels.

  @BAPI-3
  Scenario: An in-stock product returns its quantity
    Given "Stoneware mug" has 12 in stock
    When I GET /stock/stoneware-mug
    Then the response contains a quantity of 12

  @BAPI-3
  Scenario: An out-of-stock product returns zero
    Given "Linen tea towel" is out of stock
    When I GET /stock/linen-tea-towel
    Then the response contains a quantity of 0
