abstract class Animal {
  void sound();
}

class Lion extends Animal {
  @override
  void sound() {
    print("Lion roars");
  }
}

class Tiger extends Animal {
  @override
  void sound() {
    print("Tiger growls");
  }
}

void main() {
  Animal lion = Lion();
  lion.sound();

  Animal tiger = Tiger();
  tiger.sound();
}