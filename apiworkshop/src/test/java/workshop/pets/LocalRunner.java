package workshop.pets;

import com.intuit.karate.junit5.Karate;

public class LocalRunner {

    String tags = "@Regression";

    @Karate.Test
    Karate testPets() {
        return Karate.run("classpath:workshop/pets/crudPets.feature").tags(tags);
    }
}
