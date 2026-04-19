class Product {
  String productId;
  String productName;
  String picture;
  double price;
  int quantity;

  // Constructor thường
  Product(this.productId, this.productName, this.picture, this.price, this.quantity);

  // Constructor đặt tên
  Product.create(this.productId, this.productName)
      : picture = "",
        price = 0,
        quantity = 0;

  // Phương thức hiển thị
  void display() {
    print("ID: $productId");
    print("Name: $productName");
    print("Picture: $picture");
    print("Price: $price");
    print("Quantity: $quantity");
    print("----------------------");
  }
}

void main() {
  // Tạo bằng constructor thường
  Product p1 = Product("P01", "Laptop", "laptop.png", 1500, 10);

  // Tạo bằng constructor create
  Product p2 = Product.create("P02", "Mouse");

  p1.display();
  p2.display();
}