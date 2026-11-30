@PetsE2E
Feature: End to end testing for Pets

Background:
    * def petsURL = 'https://petstore.swagger.io/v2/pet'
    * def Java_PATH = "workshop.pets.java"
    * def javaFunctions = Java.type(Java_PATH + '.CallingJava')
    * def petId = javaFunctions.randomNumber()
    * def payload = read ('classpath:workshop/pets/payload/petPayload.json')
    * def petCreated = false

    * configure afterScenario = 
    """
    function(){
        var petCreated = karate.get('petCreated');
        var petId = karate.get('petId');
        var petsURL = karate.get('petsURL');

        if (petCreated === true) {
            try {
                karate.log('Deleting pet with ID:', petId);
                
                var deleteResponse = karate.call(
                    'classpath:workshop/pets/tests/moduls/deletePet.feature',
                    {
                        url: petsURL,
                        petId: petId
                    }
                );
                    karate.log('Delete response:', deleteResponse);
                    karate.log('Pet deleted successfully');
            }
                catch(e){
                    karate.log('Error deleting pet with ID:', petId, 'Error:', e);
                }
            } else {
                karate.log('No pet was created, skipping deletion.');
            }
        }
        """

Scenario Outline: Create, return and modify pet
    # POST Pet
    * set payload.id = petId
    * set payload.name = name
    * set payload.status = status

    * call read('classpath:workshop/pets/tests/moduls/postPet.feature') { url: '#(petsURL)', payload: '#(payload)' }

    # Mark pet as successfully created
    * def petCreated = true
    * print 'DEBUG - petCreated after POST:', petCreated
    # GET Pet
    * call read('classpath:workshop/pets/tests/moduls/getPet.feature') { url: '#(petsURL)', petId: '#(petId)' }
    # PUT Pet
    * call read('classpath:workshop/pets/tests/moduls/putPet.feature') { url: '#(petsURL)', payload: '#(payload)' }
    # GET Pet changes
    * call read('classpath:workshop/pets/tests/moduls/getPet.feature') { url: '#(petsURL)', petId: '#(petId)' }
    # Assertions
    * match response.name == lowerCase
    * match response.category.id == newGroupAgeID * 1
    * match response.tags[0].id == newOwnerId * 1
    * if (response.status == 'available') karate.log('Pet is available')
    * if (response.status == 'sold') karate.log('Pet was sold')
    Examples:
      | name | newPetName | lowerCase | ageGroupId | newGroupAgeID | ownerId | newOwnerId | status |
      | Michi | Luna | luna | 13 | 14 | 2 | 3 | available |
      | Firulais | Rocky | rocky | 15 | 16 | 4 | 5 | pending |
      | Pelusa | Simba | simba | 17 | 18 | 6 | 7 | sold |