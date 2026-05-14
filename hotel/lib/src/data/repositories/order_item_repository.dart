import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class OrderItemRepository {
  final Database _sqlite;

  OrderItemRepository(this._sqlite);

  void insert(OrderItem item) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO order_items(id, orderId, productId, quantity, priceAtOrder) VALUES(?, ?, ?, ?, ?)',
      [item.id, item.orderId, item.productId, item.quantity, item.priceAtOrder],
    );
  }

  List<OrderItem> getAll() {
    final rows = _sqlite.select('SELECT id, orderId, productId, quantity, priceAtOrder FROM order_items');
    return rows.map((row) => OrderItem.fromMap(row)).toList();
  }

  List<OrderItem> getByOrderId(String orderId) {
    final rows = _sqlite.select(
      'SELECT id, orderId, productId, quantity, priceAtOrder FROM order_items WHERE orderId=?',
      [orderId],
    );
    return rows.map((row) => OrderItem.fromMap(row)).toList();
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM order_items WHERE id=?', [id]);
  }
}