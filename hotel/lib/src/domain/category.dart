import 'identity.dart';

class Category implements Identity {
  @override
  final String id;
  final String title;
  final String description;

  const Category({
    required this.id,
    required this.title,
    required this.description,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
  };

  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
    );
  }
}