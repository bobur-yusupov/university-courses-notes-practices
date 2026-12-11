import java.util.concurrent.*;

public class Ship {
    // Given code: the poison pill of the rowboat. After it, no more gold comes.
    public static final int NO_MORE_GOLD = -1;
    // Given code: the captain sails as soon as this much gold is in the hold.
    public static final int TARGET_GOLD = Island.TOTAL_GOLD / 2;

    // Exercise 2
    // TODO: Create the rowboat as a static field: a BlockingQueue<Integer> with room for 2 loads of gold.
    private static final BlockingQueue<Integer> rowboat = new ArrayBlockingQueue<>(2);
    // TODO: Create a static int goldInHold: the gold stored on the ship.
    private static int goldInHold = 0;
    private static final Object hold = new Object();

    // Exercise 3
    // TODO: Create a static Object hold: the lock that guards goldInHold.

    public static void load(int gold) throws InterruptedException {
        // Exercise 2
        // TODO: Put the gold into the rowboat. If the rowboat is full, wait until there is room.
        rowboat.put(gold);
    }

    public static void quartermaster() {
        // Exercise 2
        try {
            while (true) {
                // TODO: Take the loads out of the rowboat one by one; if the rowboat is empty, wait for the next load.
                int load = rowboat.take();
                // TODO: When the load is NO_MORE_GOLD, stop, and log: Quartermaster: the rowboat is empty
                if (load == NO_MORE_GOLD) {
                    log("Quartermaster: the rowboat is empty");
                    break;
                }
                // TODO: Store each load with store(gold).
                store(load);
            }
        } catch (InterruptedException e) {
            // TODO: If an InterruptedException happens, log: Quartermaster was interrupted
            log("Quartermaster was interrupted");
        }
    }

    public static void store(int gold) {
        // Exercise 2
        // TODO: Add the gold to goldInHold, then log: Quartermaster stores <gold> gold (hold: <goldInHold>)
        synchronized (hold) {
            goldInHold += gold;
            log("Quartermaster stores " + gold + " gold (hold: " + goldInHold + ")");
            hold.notifyAll();
        }

        // Exercise 3
        // TODO: Do the above while holding the lock of hold,
        // and wake up the captain, who may be waiting for more gold.
    }

    public static int goldInHold() {
        // Exercise 2
        // TODO: Return goldInHold.

        // Exercise 3
        // TODO: Read goldInHold while holding the lock of hold.
        synchronized (hold) {
            return goldInHold;
        }
    }

    public static void captain() {
        // Exercise 3
        // TODO: Wait until goldInHold reaches TARGET_GOLD. Do not check it again and again in a loop
        // that never sleeps (busy waiting): wait on the hold, and let store() wake you up.
        // TODO: Then, still holding the lock of hold, call sail(goldInHold).
        // TODO: If an InterruptedException happens, log: Captain was interrupted
        try {
            synchronized (hold) {
                while (goldInHold < TARGET_GOLD) {
                    hold.wait();
                }
                sail(goldInHold);
            }
        } catch (InterruptedException e) {
            log("Captain was interrupted");
        }
    }

    // ===== Given code, do not modify =====

    private static void sail(int gold) {
        log("Captain: " + gold + " gold on board, we sail!");
    }

    private static void log(String message) {
        System.out.println(message);
    }
}
