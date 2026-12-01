@PostPet @JSTest

Feature: Create a new pet

  Scenario: Create a new pet using POST Method
    Given url petsURL
    And request payload
    And print payload
    When method POST
    Then status 200
    And print response
