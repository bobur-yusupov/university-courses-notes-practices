class BankAccount {
    private int balance;
    public String owner;

    public BankAccount(int balance, String owner) {
        this.balance = balance;
        this.owner = owner;
    }

    public int getBalance() {
        return this.balance;
    }
}

public class Main {
    public static void main(String args[]) {
        BankAccount account = new BankAccount(1000, "Alice");

        System.out.println(account.owner);
        System.out.println(account.getBalance());
    }
}
