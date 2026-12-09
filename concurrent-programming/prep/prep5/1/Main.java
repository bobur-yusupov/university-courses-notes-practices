class NumberBox {
    private int number;
    private boolean full = false;
    private final Object lock = new Object();

    public void put(int newNumber) throws InterruptedException {
        synchronized (lock) {
            while (full) { // wait until there is space
                lock.wait();
            }

            number = newNumber;
            full = true;

            lock.notifyAll();
        }
    }

    public int take() throws InterruptedException {
        synchronized (lock) {
            while (!full) { // wait until there is something to take
                lock.wait();
            }

            int result = number;
            full = false;

            lock.notifyAll();
            return result;
        }
    }
}


public class Main {
    public static void main(String[] args) throws InterruptedException {
        NumberBox box = new NumberBox();

        Thread producer = new Thread(() -> {
            try {
                for (int i = 1; i <= 5; i++) {
                    box.put(i);
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }, "producer");

        Thread consumer = new Thread(() -> {
            try {
                for (int i = 1; i <= 5; i++) {
                    int number = box.take();
                    System.out.println("Received: " + number);
                }
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }, "consumer");



        producer.start();
        consumer.start();

        producer.join();
        consumer.join();

        System.out.println("Finished");
    }
}
