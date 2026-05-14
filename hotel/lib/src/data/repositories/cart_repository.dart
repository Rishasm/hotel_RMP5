import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class CartRepository {
  final Database _sqlite;

  CartRepository(this._sqlite);

  void insert(Cart cart) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO carts(id, userId) VALUES(?, ?)',
      [cart.id, cart.userId],
    );
  }

  List<Cart> getAll() {
    final rows = _sqlite.select('SELECT id, userId FROM carts');
    return rows.map((row) => Cart.fromMap(row)).toList();
  }

  Cart? getById(String id) {
    final rows = _sqlite.select('SELECT id, userId FROM carts WHERE id=?', [id]);
    return rows.isNotEmpty ? Cart.fromMap(rows.first) : null;
  }

  Cart? getByUserId(String userId) {
    final rows = _sqlite.select('SELECT id, userId FROM carts WHERE userId=?', [userId]);
    return rows.isNotEmpty ? Cart.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM carts WHERE id=?', [id]);
  }
}