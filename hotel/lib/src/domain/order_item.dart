import 'identity.dart';

class OrderItem implements Identity {
  @override
  final String id;
  final String orderId;
  final String productId;
  final int quantity;
  final double priceAtOrder;

  const OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.priceAtOrder,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'orderId': orderId,
    'productId': productId,
    'quantity': quantity,
    'priceAtOrder': priceAtOrder,
  };

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      id: map['id'] as String,
      orderId: map['orderId'] as String,
      productId: map['productId'] as String,
      quantity: _toInt(map['quantity']),
      priceAtOrder: _toDouble(map['priceAtOrder']),
    );
  }

  static int _toInt(Object? v) {
    if (v is int) return v;
    if (v is double) return v.toInt();
    throw FormatException('Ожидали целое число', v);
  }

  static double _toDouble(Object? v) {
    if (v is int) return v.toDouble();
    if (v is double) return v;
    throw FormatException('Ожидали число', v);
  }
}