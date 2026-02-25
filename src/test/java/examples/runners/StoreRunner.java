package examples.runners;

import com.intuit.karate.junit5.Karate;

class StoreRunner {
    @Karate.Test
    Karate testStore() {
        return Karate.run("classpath:examples/store/store.feature");
    }
}