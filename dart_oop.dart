class User {
  var _name;
  var _email;
  User.withDetails(String email, String name) : _email = email, _name = name;
  String get email => _email;
  String get name => _name;

  set name(new_name) {
    _name = new_name;
  }

  set email(new_email) {
    _email = new_email;
  }

  String toString() {
    return "User(name:$_name, email:$_email)";
  }
}

class Admin extends User {
  String role;
  Admin(String email, String name, this.role) : super.withDetails(email, name);
  String toString() {
    return "Admin(name:$_name, email :$_email, role:$role)";
  }
}

abstract class Animal {
  void makeSound() {}
}

class Cat extends Animal {
  void makeSound() {
    print("Meo");
  }
}

class Dog extends Animal {
  void makeSound() {
    print("Barking");
  }
}

class Product {
  String name;
  double price;
  Product(this.name, this.price);

  String toString() {
    return "$name Rs.$price";
  }
}

class ShoppingCart {
  List<Product> _products = [];
  void addProduct(Product product) {
    _products.add(product);
    print("${product.name} is added to the cart");
  }

  void removeProduct(Product product) {
    if (_products.remove(product)) {
      print("${product.name} is removed from the cart");
    } else {
      print("${product.name} is not found in the cart");
    }
  }

  double calculateTotal() {
    double total = 0;
    for (var product in _products) {
      total += product.price;
    }
    return total;
  }

  void showCart() {
    print("The Cart contains:");
    for (var p in _products) {
      print("- $p");
    }
  }
}

void main() {
  User user = User.withDetails("abc@gmail.com", "Sofi");
  Admin admin = Admin("ammar@gmail.com", "Ammar", "Engineer");
  print(user.email);
  print(user._name);
  print(admin.name);
  print("The implemenation of setters is:");
  user.email = "sattar@gmail.com";
  user.name = "Sattar";
  print(user.email);
  print(user.name);
  print("The implementation of extends");
  admin.name = "Meer";
  print(admin.name);
  // Method Overriding
  print(user);
  print(admin);
  // Abstract Class Implementation
  Cat cat = Cat();
  Dog dog = Dog();
  cat.makeSound();
  dog.makeSound();
  // Implementation of Add,Remove and CalculateTotal Function
  Product p1 = Product("Laptop", 1200);
  Product p2 = Product("Mobile", 800);
  ShoppingCart cart = ShoppingCart();
  cart.addProduct(p1);
  cart.addProduct(p2);
  cart.showCart();
  print("-Total Bill: ${cart.calculateTotal().toStringAsFixed(2)}");
  cart.removeProduct(p1);
  print("Now our total bill is:");
  print("Total:${cart.calculateTotal().toStringAsFixed(2)}");
}
