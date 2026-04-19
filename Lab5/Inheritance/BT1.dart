class Animal {
  void makeSound() {
    print("Animal makes a sound");
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print("Meow (Cat sound)");
  }
}

void main() {
  Cat cat = Cat();
  cat.makeSound();
}