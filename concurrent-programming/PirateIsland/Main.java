public class Main {
    // Given code: the crew is a pool of 4 pirates.
    static final int CREW = 4;

    public static void main(String[] args) throws Exception {
        // Exercise 2
        // TODO: Start Ship.quartermaster() on a separate thread.

        // Exercise 3
        // TODO: Start Ship.captain() on a separate thread.

        // Exercise 1
        // TODO: Create an ExecutorService with CREW threads.
        // TODO: For every spot (0 .. Island.SPOTS - 1), submit a task that digs the spot with
        // Island.dig(spot), and returns the gold found. Keep the returned Future objects.
        // (A lambda cannot use the loop variable: copy it into a new local variable first.)
        // Exercise 2: the task also puts the gold into the rowboat with Ship.load(gold), before it returns.
        // TODO: Add up the results of the Futures in an int goldFound.
        // TODO: Shut the pool down, and print: Gold found: <goldFound>

        // Exercise 2
        // TODO: Put the poison pill into the rowboat: Ship.load(Ship.NO_MORE_GOLD).
        // TODO: Wait until the quartermaster's thread finishes, then print: Gold in the hold: <Ship.goldInHold()>

        // Exercise 3
        // TODO: Wait until the captain's thread finishes.
    }
}
