class BankAccount {
  double balance = 0;

  void deposit(double amount) {
    balance += amount;
  }

  void withdraw(double amount) {
    balance -= amount;
  }
}

class SavingsAccount extends BankAccount {
  @override
  void withdraw(double amount) {
    if (balance - amount < 100) {
      print("Cannot withdraw: balance must be at least 100");
    } else {
      balance -= amount;
      print("Withdraw successful");
    }
  }
}

void main() {
  SavingsAccount acc = SavingsAccount();
  acc.deposit(200);
  acc.withdraw(50);
}