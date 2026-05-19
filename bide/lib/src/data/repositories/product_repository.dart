import 'package:sqlite3/sqlite3.dart';
import '../../domain/models/product.dart';
import '../database.dart';

class ProductRepository {
  final Database _db = DatabaseHelper().db;

  void create(Product product) {
    final stmt = _db.prepare(
        'INSERT INTO products (category_id, name, description, price, stock) VALUES (?, ?, ?, ?, ?)');
    stmt.execute([
      product.categoryId,
      product.name,
      product.description,
      product.price,
      product.stock,
    ]);
    stmt.close();
  }

  List<Product> readAll() {
    final ResultSet resultSet = _db.select('SELECT * FROM products');
    return resultSet.map((row) => Product.fromMap(row)).toList();
  }

  Product? readById(int id) {
    final ResultSet resultSet = _db.select('SELECT * FROM products WHERE id = ?', [id]);
    if (resultSet.isEmpty) return null;
    return Product.fromMap(resultSet.first);
  }

  void update(Product product) {
    final stmt = _db.prepare(
        'UPDATE products SET category_id = ?, name = ?, description = ?, price = ?, stock = ? WHERE id = ?');
    stmt.execute([
      product.categoryId,
      product.name,
      product.description,
      product.price,
      product.stock,
      product.id,
    ]);
    stmt.close();
  }

  void delete(int id) {
    final stmt = _db.prepare('DELETE FROM products WHERE id = ?');
    stmt.execute([id]);
    stmt.close();
  }
}