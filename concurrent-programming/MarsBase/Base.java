import java.util.concurrent.ThreadLocalRandom;
import java.util.concurrent.atomic.*;

public class Base {
    // Given code: the number of written pages of the logbook.
    private static int pages = 0;
    // Given code: two oxygen tanks; together they always hold 100%.
    private static int tankA = 50;
    private static int tankB = 50;
    private static final Object LOGBOOK_LOCK = new Object();
    private static final Object INSPECT_TRANSFER_LOCK = new Object();

    // Exercise 2
    // TODO: Create the radio as a static AtomicBoolean: it is true while somebody is talking on it.
    private static final AtomicBoolean flag = new AtomicBoolean(false);

    // ===== Exercise 1 =====

    public static void writeLogbook(String astronaut, String text) throws InterruptedException {
        // TODO: Call write(astronaut, text). The given write is NOT thread-safe:
        // make sure that only one astronaut writes the logbook at a time.
        synchronized (LOGBOOK_LOCK) {
            write(astronaut, text);
        }
    }

    public static int pages() {
        // TODO: Return pages, synchronized the same way as writeLogbook.
        synchronized (LOGBOOK_LOCK) {
            return pages;
        }
    }

    // ===== Exercise 2 =====

    public static void report(String astronaut) throws InterruptedException {
        // TODO: Try to switch the radio from free to busy: compareAndSet(false, true).
        if (flag.compareAndSet(false, true)) {
            try {
                talk(astronaut);
            } finally {
                flag.set(false);
            }
        } else {
            writeLogbook(astronaut, "could not report: the radio was busy");
        }
        // TODO: If it succeeded, call talk(astronaut), and set the radio free again in a finally block.
        // TODO: If it did not succeed, write into the logbook instead:
        // writeLogbook(astronaut, "could not report: the radio was busy")
    }

    // ===== Exercise 3 =====

    public static void checkOxygen(String astronaut) throws InterruptedException {
        // TODO: Call inspect(astronaut) so that it never runs at the same time as a transfer().
        synchronized (INSPECT_TRANSFER_LOCK) {
            inspect(astronaut);
        }
    }

    public static void pump() throws InterruptedException {
        // TODO: Call transfer() so that it never runs at the same time as an inspect(...).
        synchronized (INSPECT_TRANSFER_LOCK) {
            transfer();
        }
    }

    public static void lifeSupport() {
        // TODO: Repeat until the thread is interrupted: wait 50 ms, then pump().
        // TODO: When the thread is interrupted, log: Life support: standby
        try {
            while (!Thread.currentThread().isInterrupted()) {
                Thread.sleep(50);
                pump();
            }
        } catch (InterruptedException e) {
            
        }
        log("Life support: standby");
    }

    // ===== Given code, do not modify =====

    // Writing a page takes 20 ms. NOT thread-safe: only one astronaut may write at a time.
    private static void write(String astronaut, String text) throws InterruptedException {
        int page = pages + 1;
        Thread.sleep(20);
        pages = page;
        log("Logbook p." + page + ": " + astronaut + " " + text);
    }

    // A report to Earth takes 150 ms.
    private static void talk(String astronaut) throws InterruptedException {
        log(astronaut + " reports to Earth");
        Thread.sleep(150);
    }

    // Reading the two tanks takes 30 ms. If they do not hold 100% together: ALARM.
    private static void inspect(String astronaut) throws InterruptedException {
        int a = tankA;
        Thread.sleep(30);
        int b = tankB;
        if (a + b == 100) {
            log(astronaut + " checks the oxygen: 100%");
        } else {
            log("ALARM! " + astronaut + " reads " + (a + b) + "% oxygen");
        }
    }

    // Moving oxygen from the fuller tank to the other one takes 20 ms.
    // In the middle of it the two tanks do NOT hold 100% together.
    private static void transfer() throws InterruptedException {
        int amount = ThreadLocalRandom.current().nextInt(1, 11);
        if (tankA >= tankB) {
            tankA -= amount;
            Thread.sleep(20);
            tankB += amount;
        } else {
            tankB -= amount;
            Thread.sleep(20);
            tankA += amount;
        }
    }

    private static void log(String message) {
        System.out.println(message);
    }
}
