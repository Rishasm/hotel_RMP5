import 'identity.dart';

class Order implements Identity {
  @override
  final String id;
  final String userId;
  final DateTime createdAt;
  final String status;

  const Order({
    required this.id,
    required this.userId,
    required this.createdAt,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'userId': userId,
    'createdAt': createdAt.toIso8601String(),
    'status': status,
  };

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as String,
      userId: map['userId'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      status: map['status'] as String,
    );
  }
}