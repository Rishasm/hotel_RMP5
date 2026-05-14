import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class OrderRepository {
  final Database _sqlite;

  OrderRepository(this._sqlite);

  void insert(Order order) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO orders(id, userId, createdAt, status) VALUES(?, ?, ?, ?)',
      [order.id, order.userId, order.createdAt.toIso8601String(), order.status],
    );
  }

  List<Order> getAll() {
    final rows = _sqlite.select('SELECT id, userId, createdAt, status FROM orders');
    return rows.map((row) => Order.fromMap(row)).toList();
  }

  Order? getById(String id) {
    final rows = _sqlite.select('SELECT id, userId, createdAt, status FROM orders WHERE id=?', [id]);
    return rows.isNotEmpty ? Order.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM orders WHERE id=?', [id]);
  }
}