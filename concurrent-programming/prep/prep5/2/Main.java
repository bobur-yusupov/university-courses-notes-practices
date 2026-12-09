import java.util.concurrent.*;


public class Main {
    public static void main(String[] args) throws InterruptedException {
        ExecutorService pool = Executors.newFixedThreadPool(2);

        for (int i = 1; i <= 5; i++) {
            int taskId = i;

            pool.execute(() -> {
                System.out.println(
                    "Task " + taskId + " on "
                    + Thread.currentThread().getName()
                );
            });
        }

        pool.shutdown(); // stop accepting new tasks; allow submitted tasks to finish

        if (pool.awaitTermination(10, TimeUnit.SECONDS)) { // wait up to the specified duration for shutdown to complete
            System.out.println("All tasks finished");
        } else {
            System.out.println("Some tasks are still running");
        }
    }
}
