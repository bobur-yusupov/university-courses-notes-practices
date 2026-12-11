import java.util.Random;

// Given code, do not modify.
public class Island {
    // The island has 24 numbered spots (0..23); each spot hides 0-30 gold.
    public static final int SPOTS = 24;
    private static final int[] gold = new int[SPOTS];
    public static final int TOTAL_GOLD;

    static {
        Random random = new Random(2026);
        int total = 0;
        for (int i = 0; i < SPOTS; i++) {
            gold[i] = random.nextInt(31);
            total += gold[i];
        }
        TOTAL_GOLD = total;
    }

    // Digging a spot takes 200 ms. Returns the gold found there.
    public static int dig(int spot) throws InterruptedException {
        Thread.sleep(200);
        System.out.println("Spot " + spot + ": " + gold[spot] + " gold (dug by " + Thread.currentThread().getName() + ")");
        return gold[spot];
    }
}
