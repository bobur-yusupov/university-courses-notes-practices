import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.ThreadLocalRandom;

public class MealPickupSimulator {
    private static final int SLEEP_MIN = 100;
    private static final int SLEEP_MAX = 400;
    private static final int SHUTDOWN_TIME = 12_000;

    private static final List<String> MEAL_TYPES = List.of("PASTA", "SOUP", "SALAD");

    private static final int MEALS_PER_TYPE = 6;
    private static final int COOK_COUNT = MEAL_TYPES.size();
    private static final int STUDENT_COUNT = COOK_COUNT * MEALS_PER_TYPE;

    // TODO: Create a suitable shared inventory map.
    private static final Map<String, Integer> INVENTORY = new ConcurrentHashMap<>();

    // TODO: Create a blocking queue with capacity TWO.
    private static final BlockingQueue<String> COUNTER = new ArrayBlockingQueue<>(2);

    // TODO: Create an executor with room for all actors.
    private static final ExecutorService EXECUTOR = Executors.newFixedThreadPool(COOK_COUNT + STUDENT_COUNT);

    public static void main(String[] args) throws InterruptedException {
        try {
            // TODO: Initialize inventory.
            MEAL_TYPES.forEach(meal -> INVENTORY.put(meal, MEALS_PER_TYPE));

            // TODO: Submit one cook for each meal type.
            MEAL_TYPES.forEach(mealType -> {
                Runnable job = () -> {
                    try {
                        cookAction(mealType);
                    } catch (InterruptedException e) {
                        Thread.currentThread().interrupt();
                    }
                };
                EXECUTOR.submit(job);
            });

            // TODO: Submit six students for each meal type.
            // Every student must have a unique ID.
            int nextStudentID = 1;
            for (String mealType : MEAL_TYPES) {
                for (int i = 1; i <= MEALS_PER_TYPE; i++) {
                    final int studentID = nextStudentID++;
                    Runnable job = () -> {
                        try {
                            studentAction(studentID, mealType);
                        } catch (InterruptedException e) {
                            Thread.currentThread().interrupt();
                        }
                    };
                    EXECUTOR.submit(job);
                }
            }

            // TODO: Allow the simulation to run for 12 seconds.
            // Ensure cancellation is requested even if main is interrupted.
            Thread.sleep(SHUTDOWN_TIME);
        } finally {
            EXECUTOR.shutdownNow();
        }
    }

    private static void cookAction(String mealType) throws InterruptedException {

        // TODO: Publish meals while this type has inventory left.
        while(INVENTORY.get(mealType) > 0) {
            COUNTER.put(mealType);
            INVENTORY.put(
                mealType,
                INVENTORY.get(mealType) - 1
            );
            // TODO: Print when this cook has finished.
            System.out.println("Meal available: " + mealType);

            Thread.sleep(
                ThreadLocalRandom.current().nextInt(SLEEP_MIN, SLEEP_MAX + 1)
            );
        }

        System.out.println("Cook finished");
    }

    private static void studentAction(int studentId, String preferredMeal) throws InterruptedException {

        // TODO: Keep checking until successful or interrupted.
        while (!Thread.currentThread().isInterrupted()) {
            // TODO: Safely check and remove a matching front meal.
            synchronized (COUNTER) {
                if (preferredMeal.equals(COUNTER.peek())) {
                    COUNTER.take();
                    // TODO: Print success and finish after collecting ONE meal.
                    System.out.println("Student " + studentId + " got a meal type " + preferredMeal);
                    return;
                }
            }
            // TODO: Wait randomly between unsuccessful checks.
            Thread.sleep(
                ThreadLocalRandom.current().nextInt(SLEEP_MIN, SLEEP_MAX + 1)
            );
        }

    }
}
