package workshop.pets;

import com.intuit.karate.junit5.Karate;

public class JavaRunner {
    @Karate.Test
    Karate testPets() {
        return Karate.run("classpath:workshop/pets/javaTest.feature");
    }
}
