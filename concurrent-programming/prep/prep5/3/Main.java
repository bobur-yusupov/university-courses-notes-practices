import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.*;

public class Main {
    public static void main(String[] args) throws InterruptedException, ExecutionException {
        ExecutorService pool = Executors.newFixedThreadPool(2);

        try {
            List<Future<Integer>> futures = new ArrayList<>();

            for (int i=1; i<=4; i++) {
                int number = i;

                Future<Integer> future = pool.submit(() -> {
                    return number * number;
                });

                futures.add(future);
            }

            int total = 0;

            for (Future<Integer> future : futures) {
                total += future.get();
            }

            System.out.println("Total: " + total);
        } finally {
            pool.shutdown();
        }
    }
}