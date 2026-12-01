@Regression
Feature: Pet store API automation

@CreatePet
Scenario: Create a new pet using POST Method
    Given url 'https://petstore.swagger.io/v2/pet'
    And request 

    """
    {
      "id": 123456,
      "category": {
        "id": 13,
        "name": "cat"
      },
      "name": "Michi",
      "photoUrls": [
        "https://images.unsplash.com/photo-1561948955-570b1f0c3e4d"
      ],
      "tags": [
        {
          "id": 2,
          "name": "cat"
        }
      ],
      "status": "available"
    }    
    """
    When method POST
    Then status 200

    And print response
    
@PutPet
Scenario: Modify an existing pet using PUT Method
    Given url 'https://petstore.swagger.io/v2/pet'
    And request
    """
{
      "id": 123456,
      "category": {
        "id": 13,
        "name": "turtle"
      },
      "name": "Michi",
      "photoUrls": [
        ""
      ],
      "tags": [
        {
          "id": 2,
          "name": "turtle"
        }
      ],
      "status": "available"
    }
    """
    When method PUT
    Then status 200

    And match response.id == 123456
    And match response.category.name == 'turtle'
    And match response.name == 'Michi'

    And print response

@GetPet
    Scenario: Get a pet by ID using GET Method
        Given url 'https://petstore.swagger.io/v2/pet/123456'
        When method GET
        Then status 200
        And print response