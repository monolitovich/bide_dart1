import 'package:test/test.dart';
import 'package:bide/src/domain/models/category.dart';

void main() {
  group('Domain Models Test', () {
    test('Category toMap and fromMap', () {
      final category = Category(id: 1, name: 'Классические костюмы');
      final map = category.toMap();

      expect(map['id'], 1);
      expect(map['name'], 'Классические костюмы');

      final newCategory = Category.fromMap(map);
      
      expect(newCategory.id, 1);
      expect(newCategory.name, 'Классические костюмы');
    });
  });
}