import 'package:bide/src/cli/menu.dart';
import 'package:bide/src/data/database.dart';

void main(List<String> arguments) {
  final dbHelper = DatabaseHelper();
  dbHelper.init();

  final menu = Menu();
  menu.run();

  dbHelper.db.close(); 
}