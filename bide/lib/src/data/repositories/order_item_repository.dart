import 'package:sqlite3/sqlite3.dart';
import '../../domain/models/order_item.dart';
import '../database.dart';

class OrderItemRepository {
  final Database _db = DatabaseHelper().db;

  void create(OrderItem orderItem) {
    final stmt = _db.prepare(
        'INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?)');
    stmt.execute([
      orderItem.orderId,
      orderItem.productId,
      orderItem.quantity,
      orderItem.unitPrice,
    ]);
    stmt.close();
  }

  List<OrderItem> readAll() {
    final ResultSet resultSet = _db.select('SELECT * FROM order_items');
    return resultSet.map((row) => OrderItem.fromMap(row)).toList();
  }

  OrderItem? readById(int id) {
    final ResultSet resultSet = _db.select('SELECT * FROM order_items WHERE id = ?', [id]);
    if (resultSet.isEmpty) return null;
    return OrderItem.fromMap(resultSet.first);
  }

  void update(OrderItem orderItem) {
    final stmt = _db.prepare(
        'UPDATE order_items SET order_id = ?, product_id = ?, quantity = ?, unit_price = ? WHERE id = ?');
    stmt.execute([
      orderItem.orderId,
      orderItem.productId,
      orderItem.quantity,
      orderItem.unitPrice,
      orderItem.id,
    ]);
    stmt.close();
  }

  void delete(int id) {
    final stmt = _db.prepare('DELETE FROM order_items WHERE id = ?');
    stmt.execute([id]);
    stmt.close();
  }
}