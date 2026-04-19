class Person {
  String firstName;
  String lastName;

  Person(this.firstName, this.lastName);

  String getFirstName() => firstName;
  String getLastName() => lastName;
}

class Employee extends Person {
  int employeeId;
  String jobTitle;

  Employee(String firstName, String lastName, this.employeeId, this.jobTitle)
      : super(firstName, lastName);

  int getEmployeeId() => employeeId;

  @override
  String getLastName() {
    return "$lastName ($jobTitle)";
  }
}

void main() {
  Employee emp = Employee("An", "Nguyen", 101, "Developer");
  print(emp.getLastName());
}