import 'package:sqlite3/sqlite3.dart';
import '../../domain/models/order.dart';
import '../database.dart';

class OrderRepository {
  final Database _db = DatabaseHelper().db;

  void create(Order order) {
    final stmt = _db.prepare('INSERT INTO orders (customer_id, order_date, status) VALUES (?, ?, ?)');
    stmt.execute([order.customerId, order.orderDate, order.status]);
    stmt.close();
  }

  List<Order> readAll() {
    final ResultSet resultSet = _db.select('SELECT * FROM orders');
    return resultSet.map((row) => Order.fromMap(row)).toList();
  }

  Order? readById(int id) {
    final ResultSet resultSet = _db.select('SELECT * FROM orders WHERE id = ?', [id]);
    if (resultSet.isEmpty) return null;
    return Order.fromMap(resultSet.first);
  }

  void update(Order order) {
    final stmt = _db.prepare('UPDATE orders SET customer_id = ?, order_date = ?, status = ? WHERE id = ?');
    stmt.execute([order.customerId, order.orderDate, order.status, order.id]);
    stmt.close();
  }

  void delete(int id) {
    final stmt = _db.prepare('DELETE FROM orders WHERE id = ?');
    stmt.execute([id]);
    stmt.close();
  }
}