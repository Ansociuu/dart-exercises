abstract class Employee {
  double calculateSalary();
  void displayInfo();
}

class Manager extends Employee {
  String name;
  double baseSalary;

  Manager(this.name, this.baseSalary);

  @override
  double calculateSalary() {
    return baseSalary + 2000; // thưởng quản lý
  }

  @override
  void displayInfo() {
    print("Manager: $name");
    print("Salary: ${calculateSalary()}");
  }
}

class Programmer extends Employee {
  String name;
  int workingHours;

  Programmer(this.name, this.workingHours);

  @override
  double calculateSalary() {
    return workingHours * 20;
  }

  @override
  void displayInfo() {
    print("Programmer: $name");
    print("Salary: ${calculateSalary()}");
  }
}

void main() {
  Manager m = Manager("An", 5000);
  m.displayInfo();

  print("-------------");

  Programmer p = Programmer("Binh", 160);
  p.displayInfo();
}