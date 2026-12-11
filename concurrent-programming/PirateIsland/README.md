# Pirate Island – in-class exercise

**What you practise:** `ExecutorService` with `Callable` and `Future` · a `BlockingQueue` between
two threads, stopped with a poison pill · waiting for a condition with `wait` / `notifyAll`.

## The program

A pirate crew digs out the 24 spots of an island. Digging one spot is one task, and the crew is a
thread pool of 4 threads (`CREW`). The gold of each spot is put into a rowboat that holds at most
2 loads; the quartermaster takes the loads out of the rowboat one by one and stores them in the
hold of the ship. The captain waits on the ship, and as soon as there is enough gold in the hold
(`TARGET_GOLD`), the captain announces that the ship sails.

| Class | Contents | Your job? |
|---|---|---|
| `Island` | the gold of the spots; `dig(spot)` digs a spot (200 ms) and returns its gold | given |
| `Ship` | the rowboat, the hold, the quartermaster and the captain | you write it |
| `Main` | starts the threads and the tasks | you write it |

Write your code under the `TODO` lines. Run it with:

```
javac *.java
java Main
```

Run the program several times: a concurrency bug does not show up in every run.

## Exercise 1 – Digging with a thread pool

In `Main`:

1. Create an `ExecutorService` with `CREW` threads.
2. For every spot from `0` to `Island.SPOTS - 1`, submit a task that digs the spot with
   `Island.dig(spot)` and returns the gold found. Keep the returned `Future` objects.
   (A lambda cannot use the loop variable itself: copy it into a new local variable first.)
3. Add up the results of the `Future`s into `goldFound`.
4. Shut the pool down, and print `Gold found: <goldFound>`.

Check the output: every spot from 0 to 23 is dug exactly once, at most 4 at the same time (by
different `pool-...` threads), the program prints `Gold found: 384`, and then it terminates.

## Exercise 2 – The rowboat

In `Ship`:

1. Create the rowboat as a static field: a `BlockingQueue<Integer>` with room for 2 loads.
   Create a static `int goldInHold` for the gold stored on the ship.
2. `load(gold)` puts the gold into the rowboat; if the rowboat is full, it waits until there is room.
3. `store(gold)` adds the gold to `goldInHold` and logs
   `Quartermaster stores <gold> gold (hold: <goldInHold>)`. `goldInHold()` returns `goldInHold`.
4. `quartermaster()` takes the loads out of the rowboat one by one (waiting if the rowboat is
   empty), and stores each with `store(gold)`. When the load is `NO_MORE_GOLD`, it stops and logs
   `Quartermaster: the rowboat is empty`. On an `InterruptedException` it logs
   `Quartermaster was interrupted`.

In `Main`:

5. Before the pool, start `Ship.quartermaster()` on a separate thread.
6. Each digging task also puts its gold into the rowboat with `Ship.load(gold)`, before it returns.
7. After the pool is shut down, put the poison pill into the rowboat (`Ship.load(Ship.NO_MORE_GOLD)`),
   wait until the quartermaster's thread finishes, and print `Gold in the hold: <gold>`.

Check the output: `Gold in the hold` is the same as `Gold found` (384), and the program terminates.

## Exercise 3 – The captain waits

The captain runs on a separate thread, and must not burn the CPU while waiting: the captain's
thread sleeps until `store` wakes it up.

In `Ship`:

1. Create a static `Object hold`: the lock that guards `goldInHold`. From now on, `store` and
   `goldInHold()` use `goldInHold` only while holding this lock.
2. `store(gold)` wakes up the captain each time it has added gold.
3. `captain()` waits on the hold until `goldInHold` reaches `TARGET_GOLD`, and then, still holding
   the lock, calls the given `sail(goldInHold)`. On an `InterruptedException` it logs
   `Captain was interrupted`.

In `Main`:

4. Before the pool, start `Ship.captain()` on a separate thread, and at the end wait until it finishes.

Check the output: the captain sails exactly once, with at least `TARGET_GOLD` (192) gold, and the
program terminates.
