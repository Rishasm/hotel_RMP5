import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class ProductRepository {
  final Database _sqlite;

  ProductRepository(this._sqlite);

  void insert(Product product) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO products(id, title, price, categoryId) VALUES(?, ?, ?, ?)',
      [product.id, product.title, product.price, product.categoryId],
    );
  }

  List<Product> getAll() {
    final rows = _sqlite.select('SELECT id, title, price, categoryId FROM products');
    return rows.map((row) => Product.fromMap(row)).toList();
  }

  Product? getById(String id) {
    final rows = _sqlite.select('SELECT id, title, price, categoryId FROM products WHERE id=?', [id]);
    return rows.isNotEmpty ? Product.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM products WHERE id=?', [id]);
  }
}