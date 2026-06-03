import 'package:sales/models/category.dart';

class Product {
  final dynamic id;
  final String name;
  final double price;
  final String description;
  final Category category;
  final int stock;
  final bool? isActive;

  Product(
      this.id,
      this.name,
      this.price,
      this.description,
      this.category, {
        this.stock = 100,
        this.isActive,
      });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      json['id'],
      json['name'] ?? '',
      double.tryParse(json['price'].toString()) ?? 0.0,
      json['code'] ?? '',
      Category.fromJson(json['category'] ?? {}),
      stock: int.tryParse(json['stock'].toString()) ?? 0,
      isActive: json['isActive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'code': description,
      'price': price,
      'stock': stock,
      'categoryId': category.id,
    };
  }
}