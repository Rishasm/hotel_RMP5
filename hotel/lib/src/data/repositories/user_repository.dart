import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class UserRepository {
  final Database _sqlite;

  UserRepository(this._sqlite);

  void insert(User user) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO users(id, name, email) VALUES(?, ?, ?)',
      [user.id, user.name, user.email],
    );
  }

  List<User> getAll() {
    final rows = _sqlite.select('SELECT id, name, email FROM users');
    return rows.map((row) => User.fromMap(row)).toList();
  }

  User? getById(String id) {
    final rows = _sqlite.select('SELECT id, name, email FROM users WHERE id=?', [id]);
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  void update(User user) {
    _sqlite.execute(
      'UPDATE users SET name=?, email=? WHERE id=?',
      [user.name, user.email, user.id],
    );
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM users WHERE id=?', [id]);
  }
}