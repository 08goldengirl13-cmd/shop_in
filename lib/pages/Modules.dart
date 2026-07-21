import 'dart:ui';

class Product {
  String image;
  String name;
  int price;
  Color color;
  double stars;
  int review;

  Product({
    required this.image,
    required this.name,
    required this.price,
    required this.color,
    required this.stars,
    required this.review,
  });
}
