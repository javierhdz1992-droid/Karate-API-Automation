package workshop.pets;

import com.intuit.karate.junit5.Karate;

public class PetsRunner {
    String path = "classpath:workshop/pets/tests/";
    String tags = "@PetsE2E";

    @Karate.Test
    Karate testPets() {
        return Karate.run(path).tags(tags);
    }
}