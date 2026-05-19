import 'package:sqlite3/sqlite3.dart';
import '../../domain/models/category.dart';
import '../database.dart';

class CategoryRepository {
  final Database _db = DatabaseHelper().db;

  void create(Category category) {
    final stmt = _db.prepare('INSERT INTO categories (name) VALUES (?)');
    stmt.execute([category.name]);
    stmt.close();
  }

  List<Category> readAll() {
    final ResultSet resultSet = _db.select('SELECT * FROM categories');
    return resultSet.map((row) => Category.fromMap(row)).toList();
  }

  Category? readById(int id) {
    final ResultSet resultSet = _db.select('SELECT * FROM categories WHERE id = ?', [id]);
    if (resultSet.isEmpty) return null;
    return Category.fromMap(resultSet.first);
  }

  void update(Category category) {
    final stmt = _db.prepare('UPDATE categories SET name = ? WHERE id = ?');
    stmt.execute([category.name, category.id]);
    stmt.close();
  }

  void delete(int id) {
    final stmt = _db.prepare('DELETE FROM categories WHERE id = ?');
    stmt.execute([id]);
    stmt.close();
  }
}