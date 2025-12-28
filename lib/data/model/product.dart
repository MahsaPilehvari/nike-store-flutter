import 'package:hive_flutter/hive_flutter.dart';
part 'product.g.dart';

@HiveType(typeId: 0)
class Product {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String title;
  @HiveField(2)
  final int price;
  @HiveField(3)
  final int previousPrice;
  @HiveField(4)
  final int discount;
  @HiveField(5)
  final String image;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.previousPrice,
    required this.discount,
    required this.image,
  });
  factory Product.fromJson(Map<String, dynamic> element) {
    return Product(
      id: element['id'] ?? 0,
      title: element['title'] ?? "",
      price: element['price'] ?? 0,
      previousPrice: element['previous_price'] ?? 0,
      discount: element['discount'] ?? 0,
      image: element['image'] ?? "",
    );
  }

  Product.hive({
    required this.id,
    required this.title,
    required this.price,
    required this.previousPrice,
    required this.discount,
    required this.image,
  });
}

class ProductSort {
  static const latest = 0;
  static const popular = 1;
  static const priceHighToLow = 2;
  static const priceLowToHigh = 3;

  ProductSort._();

  static List<String> get sortNames => [
    'جدیدترین',
    'پر بازدیدترین',
    'قیمت: از زیاد به کم',
    'قیمت: از کم به زیاد',
  ];
}
