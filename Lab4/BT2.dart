class Employee {
  String _employeeId;
  String _fullName;
  bool _gender;
  String _birthDay;
  double _salary;
  String _department;

  // Constructor
  Employee(this._employeeId, this._fullName, this._gender,
      this._birthDay, this._salary, this._department);

  // Getter & Setter
  String get employeeId => _employeeId;
  set employeeId(String value) => _employeeId = value;

  String get fullName => _fullName;
  set fullName(String value) => _fullName = value;

  bool get gender => _gender;
  set gender(bool value) => _gender = value;

  String get birthDay => _birthDay;
  set birthDay(String value) => _birthDay = value;

  double get salary => _salary;
  set salary(double value) => _salary = value;

  String get department => _department;
  set department(String value) => _department = value;

  // Chuyển sang Map
  Map<String, Object?> toMap() {
    return {
      "employeeId": _employeeId,
      "fullName": _fullName,
      "gender": _gender,
      "birthDay": _birthDay,
      "salary": _salary,
      "department": _department,
    };
  }

  // Factory từ Map
  factory Employee.fromJson(Map<String, Object?> json) {
    return Employee(
      json["employeeId"] as String,
      json["fullName"] as String,
      json["gender"] as bool,
      json["birthDay"] as String,
      json["salary"] as double,
      json["department"] as String,
    );
  }

  // Hàm private xử lý gender
  String _getGenderText() {
    return _gender ? "Male" : "Female";
  }

  // Hiển thị
  void display() {
    print("ID: $_employeeId");
    print("Name: $_fullName");
    print("Gender: ${_getGenderText()}");
    print("BirthDay: $_birthDay");
    print("Salary: $_salary");
    print("Department: $_department");
    print("----------------------");
  }
}

void main() {
  Employee emp = Employee("E01", "Nguyen Van A", true, "2000-01-01", 1000, "IT");

  emp.display();

  // Test setter
  emp.salary = 2000;

  // Test toMap
  var map = emp.toMap();
  print(map);

  // Test fromJson
  Employee emp2 = Employee.fromJson(map);
  emp2.display();
}