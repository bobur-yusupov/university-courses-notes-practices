import java.util.concurrent.locks.*;

class StartGate {
    private final ReentrantLock lock = new ReentrantLock();
    private final Condition opened = lock.newCondition();
    private boolean open = false;

    public void awaitOpen() throws InterruptedException {
        lock.lock();
        try {
            while (!open) {
                opened.await();
            }
        } finally {
            lock.unlock();
        }
    }

    public void open() {
        lock.lock();
        try {
            open = true;
            opened.signalAll();
        } finally {
            lock.unlock();
        }
    }
}

class PriceStore {
    private int price = 100;
    private final ReadWriterLock lock = new ReentrantReadWriteLock();

    public int getPrice() {
        lock.readLock().lock();
        try {
            return price;
        } finally {
            lock.readLock().unlock();
        }
    }

    public void setPrice(int newPrice) {
        lock.writeLock().lock();
        try {
            price = newPrice;
        } finally {
            lock.writeLock().unlock();
        }
    }
}
