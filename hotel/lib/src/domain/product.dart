import 'identity.dart';

class Product implements Identity {
  @override
  final String id;
  final String title;
  final double price;
  final String categoryId;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.categoryId,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'price': price,
    'categoryId': categoryId,
  };

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      title: map['title'] as String,
      price: _toDouble(map['price']),
      categoryId: map['categoryId'] as String,
    );
  }

  static double _toDouble(Object? v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    throw FormatException('Ожидали число', v);
  }
}