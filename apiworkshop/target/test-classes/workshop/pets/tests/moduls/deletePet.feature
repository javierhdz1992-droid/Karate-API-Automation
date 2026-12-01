@DeletePet @JSTest
Feature: Delete Pet by ID
  Scenario: Delete a pet by ID using DELETE Method
    Given url url
    And path petId
    When method DELETE
    Then status 200
    And print response