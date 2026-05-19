import 'package:test/test.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  group('Database Tests', () {
    late Database db;

    setUp(() {
      db = sqlite3.openInMemory();
      db.execute('''
        CREATE TABLE categories (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL
        );
      ''');
    });

    tearDown(() {
      db.close();
    });

    test('Insert and Read Category', () {
      final stmt = db.prepare('INSERT INTO categories (name) VALUES (?)');
      stmt.execute(['Смокинги']);
      stmt.close();

      final result = db.select('SELECT * FROM categories WHERE name = ?', ['Смокинги']);
      
      expect(result.isNotEmpty, isTrue);
      expect(result.first['name'], 'Смокинги');
    });
  });
}