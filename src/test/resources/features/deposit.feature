Feature: Deposit money
  As a customer
  I want to deposit money through the ATM

  Background:
    Given a customer with id 1 and pin 1234 with balance 1000.0 exists
    And a customer with id 2 and pin 4321 with balance 500.0 exists
    And I login to ATM with id 1 and pin 1234

  Scenario: Deposit money into my account
    When I deposit 200.0 to my account
    Then my account balance is 1200.0

  Scenario: Deposit zero amount
    When I deposit 0.0 to my account
    Then my account balance is 1000.0

  Scenario: Deposit to increase balance before transfer
    When I deposit 500.0 to my account
    And I transfer 1000.0 to customer id 2
    Then my account balance is 500.0
    And customer id 2 account balance is 1500.0
