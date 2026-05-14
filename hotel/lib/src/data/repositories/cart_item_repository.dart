import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class CartItemRepository {
  final Database _sqlite;

  CartItemRepository(this._sqlite);

  void insert(CartItem item) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO cart_items(id, cartId, productId, quantity) VALUES(?, ?, ?, ?)',
      [item.id, item.cartId, item.productId, item.quantity],
    );
  }

  List<CartItem> getAll() {
    final rows = _sqlite.select('SELECT id, cartId, productId, quantity FROM cart_items');
    return rows.map((row) => CartItem.fromMap(row)).toList();
  }

  List<CartItem> getByCartId(String cartId) {
    final rows = _sqlite.select(
      'SELECT id, cartId, productId, quantity FROM cart_items WHERE cartId=?',
      [cartId],
    );
    return rows.map((row) => CartItem.fromMap(row)).toList();
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM cart_items WHERE id=?', [id]);
  }

  void clearCart(String cartId) {
    _sqlite.execute('DELETE FROM cart_items WHERE cartId=?', [cartId]);
  }
}