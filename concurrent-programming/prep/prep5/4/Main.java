import java.util.concurrent.*;
import java.util.ArrayList;
import java.util.List;


class NumberBox {
    private int number;
    private boolean full = false;
    private final Object lock = new Object();

    public void put(int value) throws InterruptedException {
        synchronized (lock) {
            while (full) {
                lock.wait();
            }

            number = value;
            full = true;

            lock.notifyAll();
        }
    }

    public int take() throws InterruptedException {
        synchronized (lock) {
            while (!full) {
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
    public static void main(String[] args) throws InterruptedException, ExecutionException {
        ExecutorService pool = Executors.newFixedThreadPool(2);
        NumberBox box = new NumberBox();

        Callable<Void> producer = () -> {
            for (int i = 1; i <= 10; i++) {
                box.put(i);
            }

            return null;
        };

        Callable<Integer> consumer = () -> {
            int sum = 0;

            for (int i = 1; i <= 10; i++) {
                int number = box.take();
                System.out.println("Received: " + number);
                sum += number;
            }

            return sum;
        };

        try {
            Future<Void> producerFuture = pool.submit(producer);
            Future<Integer> consumerFuture = pool.submit(consumer);

            producerFuture.get();

            int total = consumerFuture.get();
            System.out.println("Sum: " + total);
        } finally {
            pool.shutdownNow();
        }
    }
}
