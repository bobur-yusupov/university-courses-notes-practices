import java.util.concurrent.ThreadLocalRandom;

public class Astronaut implements Runnable /* TODO: Implement the interface that lets an Astronaut be passed to new Thread(...) */ {
    // Given code: every astronaut goes outside 3 times.
    public static final int TRIPS = 3;
    private static final String[] MINERALS = {"basalt", "hematite", "olivine", "ice"};

    private final String name;

    public Astronaut(String name) {
        this.name = name;
    }

    @Override
    public void run() {
        // Exercise 1
        try {
            // TODO: Repeat TRIPS times:
            for (int i = 1; i <= TRIPS; i++) {
            //   1. rest for a random time between 100 and 300 ms,
                Thread.sleep(
                    ThreadLocalRandom.current().nextInt(100, 301)
                );
            //   2. (Exercise 3) check the oxygen: Base.checkOxygen(name),
                Base.checkOxygen(name);
            //   3. go outside: explore() returns what the astronaut found,
                String foundLog = explore();
            //   4. write it into the logbook: Base.writeLogbook(name, <what was found>),
                Base.writeLogbook(name, foundLog);
            //   5. (Exercise 2) report to Earth: Base.report(name).
                Base.report(name);
            }
            // TODO: After the trips, log: <name> has finished
            log(name + " has finished");
        } catch (InterruptedException e) {
            // TODO: If an InterruptedException happens, log: <name> was interrupted
            log(name + " was interrupted");
        }
    }

    // Given code, do not modify: a trip outside takes 300 ms. Returns what the astronaut found.
    private String explore() throws InterruptedException {
        Thread.sleep(300);
        return "found " + MINERALS[ThreadLocalRandom.current().nextInt(MINERALS.length)];
    }

    private static void log(String message) {
        System.out.println(message);
    }

    @Override
    public String toString() {
        return name;
    }
}
