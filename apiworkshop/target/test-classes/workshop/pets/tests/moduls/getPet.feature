  @GetPet @JSTest
    Feature: Get a pet by ID
        Scenario: Get a pet by ID using GET Method

          * configure retry = { count: 10, interval: 1000 }

            Given url petsURL
            And path petId

            And retry until responseStatus == 200 && response.id == petId

            When method get
            Then status 200
            And print response