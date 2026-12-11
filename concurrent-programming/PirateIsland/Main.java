import java.util.concurrent.*;
import java.util.ArrayList;
import java.util.List;

public class Main {
    // Given code: the crew is a pool of 4 pirates.
    static final int CREW = 4;

    public static void main(String[] args) throws Exception {
        // Exercise 2
        // TODO: Start Ship.quartermaster() on a separate thread.
        Thread worker1 = new Thread(() -> {
            Ship.quartermaster();
        });
        worker1.start();

        // Exercise 3
        // TODO: Start Ship.captain() on a separate thread.
        Thread worker2 = new Thread(() -> {
            Ship.captain();
        });
        worker2.start();

        // Exercise 1
        // TODO: Create an ExecutorService with CREW threads.
        ExecutorService pool = Executors.newFixedThreadPool(CREW);
        // TODO: For every spot (0 .. Island.SPOTS - 1), submit a task that digs the spot with
        // Island.dig(spot), and returns the gold found. Keep the returned Future objects.
        // (A lambda cannot use the loop variable: copy it into a new local variable first.)
        List<Future<Integer>> futures = new ArrayList<>();
        for (int i = 0; i <= Island.SPOTS - 1; i++) {
            int spot = i;
            Future<Integer> future = pool.submit(() -> {
                int gold = Island.dig(spot);
                Ship.load(gold);
                return gold;
            });
            futures.add(future);
        }
        // Exercise 2: the task also puts the gold into the rowboat with Ship.load(gold), before it returns.
        // TODO: Add up the results of the Futures in an int goldFound.
        // TODO: Shut the pool down, and print: Gold found: <goldFound>
        int goldFound = 0;
        for (Future<Integer> future : futures) {
            goldFound += future.get();
        }
        pool.shutdown();
        System.out.println("Gold found: " + goldFound);

        // Exercise 2
        // TODO: Put the poison pill into the rowboat: Ship.load(Ship.NO_MORE_GOLD).
        Ship.load(Ship.NO_MORE_GOLD);
        // TODO: Wait until the quartermaster's thread finishes, then print: Gold in the hold: <Ship.goldInHold()>
        worker1.join();
        System.out.println("Gold in the hold: " + Ship.goldInHold());
        // Exercise 3
        // TODO: Wait until the captain's thread finishes.
        worker2.join();
    }
}
