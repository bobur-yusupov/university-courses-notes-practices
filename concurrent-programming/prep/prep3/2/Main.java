class TicketOffice {
    private int remainingTickets = 100;
    private int soldTickets = 0;
    private final Object lock = new Object();

    public boolean sellTicket() {
        synchronized (lock) {
            if (remainingTickets <= 0) {
                return false;
            }
    
            this.remainingTickets -= 1;
            this.soldTickets += 1;
            return true;
        }
    }

    public int getRemainingTickets() {
        synchronized (lock) {
            return this.remainingTickets;
        }
    }

    public int getSoldTickets() {
        synchronized (lock) {
            return this.soldTickets;
        }
    }

    public boolean isConsistent() {
        synchronized (lock) {
            if (this.remainingTickets >= 0 && this.soldTickets >= 0 && this.remainingTickets + this.soldTickets == 100) {
                return true;
            }

            return false;
        }
    }
}

public class Main {
    public static void main(String args[]) throws InterruptedException {
        TicketOffice ticketOffice = new TicketOffice();

        Runnable sell = (() -> {
            int successfulSales = 0;
            for (int i = 0; i < 40; i++) {
                if (ticketOffice.sellTicket()) {
                    successfulSales++;
                    System.out.println(
                        Thread.currentThread().getName() + ": Successfully sold ticket"
                    );
                } else {
                    System.out.println(
                        Thread.currentThread().getName() + ": Could not sell ticket!"
                    );
                }

            }
            System.out.println(
                Thread.currentThread().getName() + ": sold " + successfulSales
            );
        });

        Thread seller1 = new Thread(sell, "seller-1");
        Thread seller2 = new Thread(sell, "seller-2");
        Thread seller3 = new Thread(sell, "seller-3");
        Thread seller4 = new Thread(sell, "seller-4");

        Thread[] sellers = {seller1, seller2, seller3, seller4};

        for (Thread seller : sellers) {
            seller.start();
        }

        for (Thread seller : sellers) {
            seller.join();
        }

        System.out.println(
            "Remaining tickets: " + ticketOffice.getRemainingTickets() + 
            "\nSold tickets: " + ticketOffice.getSoldTickets() + 
            "\nConsistent: " + ticketOffice.isConsistent()
        );
    }
}
