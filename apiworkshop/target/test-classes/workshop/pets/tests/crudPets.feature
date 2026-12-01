@Regression
Feature: Pet store API automation

@CreatePet
Scenario Outline: Create a new pet using POST Method
    Given url 'https://petstore.swagger.io/v2/pet'
    * header Content-Type = 'application/json'
    * header Accept = 'application/json'
    * def payload = read('classpath:workshop/pets/payload/petPayload.json')
    * set payload.id = <id>
    * set payload.category.id = <categoryId>
    * set payload.category.name = "<categoryName>"
    * set payload.name = "<name>"
    * set payload.photoUrls[0] = "<photoUrl>"
    * set payload.tags[0].id = <tagId>
    * set payload.tags[0].name = "<tagName>"
    * set payload.status = "<status>"

    And request payload
    When method POST
    Then status 200

    And print response
    And match response.id == <id>
    Examples:
      | id      | categoryId | categoryName | name  | photoUrl                                                                 | tagId | tagName | status    |
      | 123456  | 13         | cat          | Michi | https://images.unsplash.com/photo-1561948955-570b1f0c3e4d               | 2     | cat     | available |
      | 123457  | 14         | dog          | Fido  | https://images.unsplash.com/photo-1558788353-f76d92427f16               | 3     | dog     | available |
      | 123458  | 15         | bird         | Tweety| https://images.unsplash.com/photo-1518791841217-8f162f1e1131            | 4     | bird    | available |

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