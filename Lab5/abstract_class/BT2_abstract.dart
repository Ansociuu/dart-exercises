import 'dart:math';

abstract class Shape {
  double calculateArea();
  double calculatePerimeter();
}

class Circle extends Shape {
  double radius;
  Circle(this.radius);

  @override
  double calculateArea() => pi * radius * radius;

  @override
  double calculatePerimeter() => 2 * pi * radius;
}

class Triangle extends Shape {
  double a, b, c;

  Triangle(this.a, this.b, this.c);

  @override
  double calculateArea() {
    double s = (a + b + c) / 2;
    return sqrt(s * (s - a) * (s - b) * (s - c));
  }

  @override
  double calculatePerimeter() => a + b + c;
}

void main() {
  Circle c = Circle(5);
  print("Circle area: ${c.calculateArea()}");
  print("Circle perimeter: ${c.calculatePerimeter()}");

  Triangle t = Triangle(3, 4, 5);
  print("Triangle area: ${t.calculateArea()}");
  print("Triangle perimeter: ${t.calculatePerimeter()}");
}