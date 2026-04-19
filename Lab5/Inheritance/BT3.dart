class Shape {
  double getArea() {
    return 0;
  }
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double getArea() {
    return width * height;
  }
}

void main() {
  Rectangle rect = Rectangle(5, 3);
  print("Area: ${rect.getArea()}");
}