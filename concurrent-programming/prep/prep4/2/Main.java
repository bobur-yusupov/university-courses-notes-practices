class CountingTask implements Runnable {
    private volatile boolean running = true;
    private long count = 0;

    @Override
    public void run() {
        while (running) {
            count++;
        }
    }

    public void stopCounting() {
        running = false;
    }

    public long getCount() {
        return count;
    }
}


class SharedCounter {
    private volatile int value = 0;

    public synchronized void increment() {
        value++;
    }

    public synchronized int getValue() {
        return value;
    }
}


public class Main {
    public static void main(String[] args) throws InterruptedException {
        SharedCounter counter = new SharedCounter();
        CountingTask task = new CountingTask();
        Thread worker1 = new Thread(task, "worker-1");
        Thread worker2 = new Thread(() -> {
            for (int i = 0; i < 1_000_000; i++) {
                counter.increment();
            }
        }, "worker-2");
        Thread worker3 = new Thread(() -> {
            for (int i = 0; i < 1_000_000; i++) {
                counter.increment();
            }
        }, "worker-3");

        worker1.start();
        worker2.start();
        worker3.start();

        worker2.join();
        worker3.join();

        Thread.sleep(1000);

        task.stopCounting();
        worker1.join();
        System.out.println(task.getCount());
        System.out.println(counter.getValue());
    }
}
