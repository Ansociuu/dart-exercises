abstract class BankAccount {
  double balance = 0;

  void deposit(double amount);
  void withdraw(double amount);
}

class SavingsAccount extends BankAccount {
  @override
  void deposit(double amount) {
    balance += amount;
  }

  @override
  void withdraw(double amount) {
    if (balance >= amount) {
      balance -= amount;
      print("Withdraw success");
    }
  }
}

class CurrentAccount extends BankAccount {
  @override
  void deposit(double amount) {
    balance += amount;
  }

  @override
  void withdraw(double amount) {
    balance -= amount; // cho phép âm
    print("Withdraw (overdraft allowed)");
  }
}

void main() {
  SavingsAccount s = SavingsAccount();
  s.deposit(500);
  s.withdraw(200);
  print("Savings balance: ${s.balance}");

  CurrentAccount c = CurrentAccount();
  c.deposit(300);
  c.withdraw(500);
  print("Current balance: ${c.balance}");
}