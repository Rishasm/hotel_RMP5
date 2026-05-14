import 'package:hotel/hotel.dart';
import 'package:test/test.dart';
import 'dart:io';

void main() {
  test('User toMap/fromMap works', () {
    const user = User(id: '1', name: 'Test', email: 'test@test.com');
    final map = user.toMap();
    expect(map['id'], '1');
    final restored = User.fromMap(map);
    expect(restored.id, '1');
  });

  test('SQLite insert and read user', () {
    final tempFile = File('test.db');
    final db = HotelDatabase(tempFile.path);
    final repo = UserRepository(db.sqlite);
    repo.insert(const User(id: '1', name: 'Test', email: 'test@test.com'));
    final user = repo.getById('1');
    expect(user, isNotNull);
    expect(user!.name, 'Test');
    db.close();
    tempFile.deleteSync();
  });

  test('DateTime parse valid and invalid', () {
    expect(() => DateTime.parse('2025-12-31T14:30:00'), returnsNormally);
    expect(() => DateTime.parse('invalid'), throwsException);
  });
}