import java.util.*;

public class Main {
    static final String[] names = {"Ada", "Boris", "Chen", "Dalia", "Emeka", "Freya"};

    public static void main(String[] args) throws Exception {
        // Exercise 3
        // TODO: Start Base.lifeSupport() on a separate thread.
        Thread worker1 = new Thread(() -> {
            Base.lifeSupport();
        });
        worker1.start();

        // Exercise 1
        List<Thread> threads = new ArrayList<>();
        // TODO: For every name, start an Astronaut on a separate thread (new Thread(...)).
        // TODO: Wait until every astronaut's thread finishes (join).
        // TODO: Print: Logbook: <Base.pages()> pages
        for (String name : names) {
            Thread astronaut = new Thread(new Astronaut(name));
            threads.add(astronaut);
            astronaut.start();
        }

        for (Thread t: threads) {
            try {
                t.join();
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }

        System.out.println("Logbook: " + Base.pages() + " pages");

        // Exercise 3
        // TODO: Interrupt the life support's thread, and wait until it finishes.
        worker1.interrupt();
        worker1.join();
    }
}
