@PutPet
Feature: Modify an existing pet using PUT Method
Scenario: Modify an existing pet using PUT Method
    Given url petsURL
    # Set new values
    * payload.category.id = newGroupAgeID
    * payload.tags[0].id = newOwnerId
    * payload.name = javaFunctions.convertLowerString(newPetName)

    And request payload
    When method PUT
    Then status 200
    And print response