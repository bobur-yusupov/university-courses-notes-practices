class Counter {
    private int value = 0;

    // public void increment() {
    //     value++;
    // }

    public synchronized void increment() {
        value++;
    }

    public int getValue() {
        return value;
    }
}

public class Main {
    public static void main(String args[]) throws InterruptedException {
        Counter counter = new Counter();

        Runnable task = (() -> {
            for (int i = 0; i < 1_000_000; i++) {
                counter.increment();
            }
        });

        Thread first = new Thread(task, "first");
        Thread second = new Thread(task, "second");

        first.start();
        second.start();

        first.join();
        second.join();

        System.out.println("Expected: 2000000");
        System.out.println("Actual: " + counter.getValue());
    }
}
