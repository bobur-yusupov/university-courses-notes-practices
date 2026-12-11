import java.util.*;
import java.util.concurrent.*;

public class MealPickupSimulator {
    private static final int SLEEP_MIN = 100;
    private static final int SLEEP_MAX = 400;
    private static final int SHUTDOWN_TIME = 12_000;

    private static final List<String> MEAL_TYPES =
        List.of("PASTA", "SOUP", "SALAD");

    private static final int MEALS_PER_TYPE = 6;
    private static final int COOK_COUNT = MEAL_TYPES.size();
    private static final int STUDENT_COUNT =
        COOK_COUNT * MEALS_PER_TYPE;

    // TODO: Create a suitable shared inventory map.
    private static final Map<String, Integer> INVENTORY = new ConcurrentHashMap<>();

    // TODO: Create a blocking queue with capacity TWO.
    private static final BlockingQueue<String> COUNTER = new ArrayBlockingQueue<>(2);

    // TODO: Create an executor with room for all actors.
    private static final ExecutorService EXECUTOR = Executors.newFixedThreadPool(STUDENT_COUNT);

    public static void main(String[] args)
            throws InterruptedException {

        // TODO: Initialize inventory.

        // TODO: Submit one cook for each meal type.

        // TODO: Submit six students for each meal type.
        // Every student must have a unique ID.

        // TODO: Allow the simulation to run for 12 seconds.
        // Ensure cancellation is requested even if main is interrupted.
    }

    private static void cookAction(String mealType)
            throws InterruptedException {

        // TODO: Publish meals while this type has inventory left.

        // TODO: Print when this cook has finished.
    }

    private static void studentAction(
            int studentId, String preferredMeal)
            throws InterruptedException {

        // TODO: Keep checking until successful or interrupted.

        // TODO: Safely check and remove a matching front meal.

        // TODO: Print success and finish after collecting ONE meal.

        // TODO: Wait randomly between unsuccessful checks.
    }
}
