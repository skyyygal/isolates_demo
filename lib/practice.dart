import 'dart:io';

class Product {
  int id;
  String name;
  int price;
  Product({required this.id, required this.name, required this.price});
}

class CartItems {
  Product itemName;
  int itemCount;
  CartItems({required this.itemName, required this.itemCount});
}

class Cart {
  List<CartItems> items;
  int total;
  Cart({required this.items, required this.total});
}

void main() {
  //  E-Commerce.

  stdout.write("Enter your item: ");

  String? item = stdin.readLineSync();
  stdout.writeAll(["Item", "Item count"]);

  // StringBuffer buffer = StringBuffer();
  // while (true) {
  //   String? line = stdin.readLineSync();
  //   if (line == 'END') break;
  //   buffer.writeln(line);
  // }
}
