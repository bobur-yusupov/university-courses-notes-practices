# Mars Base – in-class exercise

**What you practise:** starting and joining threads · mutual exclusion on shared data ·
`AtomicBoolean` with `compareAndSet` · stopping a thread with `interrupt`.

## The program

Six astronauts work on a Mars base; each of them is a thread. Every astronaut goes outside 3 times
(`TRIPS`). After each trip the astronaut writes what they found into the base's logbook, and then
reports to Earth on the base's only radio. Meanwhile the life support thread keeps moving oxygen
between two tanks, and the astronauts check the oxygen before going outside.

| Class | Contents | Your job? |
|---|---|---|
| `Astronaut` | one astronaut's trips | you write `run()` |
| `Base` | the logbook, the radio, the oxygen tanks and life support | you write the methods without "Given code" |
| `Main` | starts and stops the threads | you write it |

Write your code under the `TODO` lines. Run it with:

```
javac *.java
java Main
```

Run the program several times: a concurrency bug does not show up in every run.

## Exercise 1 – The crew and the logbook

The given `write(astronaut, text)` writes one page into the logbook in 20 ms. It is **not**
thread-safe: if two astronauts write at the same time, a page is lost.

In `Astronaut`:

1. Implement the interface that lets an `Astronaut` be passed to `new Thread(...)`.
2. `run()` repeats `TRIPS` times: rest for a random time between 100 and 300 ms, go outside with the
   given `explore()` (it returns what the astronaut found), and write it into the logbook with
   `Base.writeLogbook(name, <what was found>)`.
3. After the trips it logs `<name> has finished`; on an `InterruptedException` it logs
   `<name> was interrupted`.

In `Base`:

4. `writeLogbook(astronaut, text)` calls `write(astronaut, text)` so that only one astronaut writes
   the logbook at a time. `pages()` returns `pages`, synchronized the same way.

In `Main`:

5. For every name, start an `Astronaut` on a separate thread; then wait until all of them finish.
6. Print `Logbook: <pages> pages`.

Check the output: every astronaut finishes, and the logbook has 18 pages (6 astronauts × 3 trips),
numbered from 1 to 18, with no number missing or repeated. (If two astronauts write at the same
time, a page number repeats, and a page is lost.)

## Exercise 2 – The radio

The base has one radio, and only one astronaut may talk on it at a time. An astronaut who finds the
radio busy does not wait: they write a note into the logbook instead.

In `Base`:

1. Create the radio as a static `AtomicBoolean`: it is `true` while somebody is talking on it.
2. `report(astronaut)` tries to switch the radio from free to busy with `compareAndSet(false, true)`
   (it sets the value to `true` only if it is `false` now, in one atomic step, and returns whether
   it did). If it succeeded, it calls the given `talk(astronaut)`, and sets the radio free again in
   a `finally` block. If not, it calls `writeLogbook(astronaut, "could not report: the radio was busy")`.

In `Astronaut`:

3. After writing the logbook, the astronaut reports to Earth: `Base.report(name)`.

Check the output: after every trip there is either a `reports to Earth` line or a
`could not report` logbook entry. (So from now on the logbook has more than 18 pages: one extra page
for every busy radio.)

## Exercise 3 – Life support

The given `transfer()` moves oxygen between the two tanks; in the middle of it the tanks do **not**
hold 100% together. The given `inspect(astronaut)` reads both tanks, and sounds an `ALARM` if it
sees a half-finished transfer.

In `Base`:

1. `checkOxygen(astronaut)` calls `inspect(astronaut)`, and `pump()` calls `transfer()`, so that an
   inspection never runs at the same time as a transfer.
2. `lifeSupport()` repeats until its thread is interrupted: wait 50 ms, then `pump()`. When the
   thread is interrupted, it logs `Life support: standby`.

In `Astronaut`:

3. Before going outside, the astronaut checks the oxygen: `Base.checkOxygen(name)`.

In `Main`:

4. Before the astronauts, start `Base.lifeSupport()` on a separate thread. After the astronauts have
   finished, interrupt it, and wait until it finishes.

Check the output: every oxygen check says `100%` (there is no `ALARM` line), and the program ends
with `Life support: standby`.
