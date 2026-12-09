import java.util.concurrent.*;

public class Main {
    public static void main(String[] args) throws InterruptedException, ExecutionException {
        BlockingQueue<Integer> queue = new ArrayBlockingQueue<>(1);
        ExecutorService pool = Executor.newFixedThreadPool(2);

        Callable<Void> producer = () -> {
            for (int i = 1; i <= 10; i++) {
                queue.put(i);
            }
            return null;
        };

        Callable<Integer> consumer = () -> {
            int sum = 0;
            
            for (int i = 1; i <= 10; i++) {
                int number = queue.take();
                System.out.println("Received: " + number);
                sum += number;
            }

            return sum;
        };

        try {
            Future<Void> produced = pool.submit(producer);
            Future<Integer> consumed = pool.submit(consumer);

            produced.get();
            System.out.println("Sum: " + consumed.get());
        } finally {
            pool.shutdownNow();
        }
    }
}
