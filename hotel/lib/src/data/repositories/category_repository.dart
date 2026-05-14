import 'package:hotel/hotel.dart';
import 'package:sqlite3/sqlite3.dart';

class CategoryRepository {
  final Database _sqlite;

  CategoryRepository(this._sqlite);

  void insert(Category category) {
    _sqlite.execute(
      'INSERT OR REPLACE INTO categories(id, title, description) VALUES(?, ?, ?)',
      [category.id, category.title, category.description],
    );
  }

  List<Category> getAll() {
    final rows = _sqlite.select('SELECT id, title, description FROM categories');
    return rows.map((row) => Category.fromMap(row)).toList();
  }

  Category? getById(String id) {
    final rows = _sqlite.select('SELECT id, title, description FROM categories WHERE id=?', [id]);
    return rows.isNotEmpty ? Category.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _sqlite.execute('DELETE FROM categories WHERE id=?', [id]);
  }
}