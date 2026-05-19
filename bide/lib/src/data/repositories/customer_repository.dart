import 'package:sqlite3/sqlite3.dart';
import '../../domain/models/customer.dart';
import '../database.dart';

class CustomerRepository {
  final Database _db = DatabaseHelper().db;

  void create(Customer customer) {
    final stmt = _db.prepare('INSERT INTO customers (name, phone, email) VALUES (?, ?, ?)');
    stmt.execute([customer.name, customer.phone, customer.email]);
    stmt.close();
  }

  List<Customer> readAll() {
    final ResultSet resultSet = _db.select('SELECT * FROM customers');
    return resultSet.map((row) => Customer.fromMap(row)).toList();
  }

  Customer? readById(int id) {
    final ResultSet resultSet = _db.select('SELECT * FROM customers WHERE id = ?', [id]);
    if (resultSet.isEmpty) return null;
    return Customer.fromMap(resultSet.first);
  }

  void update(Customer customer) {
    final stmt = _db.prepare('UPDATE customers SET name = ?, phone = ?, email = ? WHERE id = ?');
    stmt.execute([customer.name, customer.phone, customer.email, customer.id]);
    stmt.close();
  }

  void delete(int id) {
    final stmt = _db.prepare('DELETE FROM customers WHERE id = ?');
    stmt.execute([id]);
    stmt.close();
  }
}