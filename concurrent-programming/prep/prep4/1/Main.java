class Worker implements Runnable {
    private volatile boolean running = true; // ensures read/write of var have visibility guarantees needed for com between threads

    // [IMPORTANT] volatile does not lock anything

    public void stopWorking() {
        running = false;
    }

    @Override
    public void run() {
        while (running) {

        }

        System.out.println("Worker stopped.");
    }
}


public class Main {
    public static void main(String[] args) throws InterruptedException {
        Worker task = new Worker();
        Thread worker = new Thread(task);

        worker.start();

        Thread.sleep(1000);
        task.stopWorking();
        
        worker.join();
        System.out.println("Main finished");
    }
}
