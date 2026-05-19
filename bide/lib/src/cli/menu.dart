import 'dart:io';
import '../data/repositories/category_repository.dart';
import '../data/repositories/product_repository.dart';
import '../data/repositories/customer_repository.dart';
import '../data/repositories/order_repository.dart';
import '../data/repositories/order_item_repository.dart';
import '../domain/models/category.dart';
import '../domain/models/product.dart';
import '../domain/models/customer.dart';
import 'input_helper.dart';

class Menu {
  final CategoryRepository _categoryRepo = CategoryRepository();
  final ProductRepository _productRepo = ProductRepository();
  final CustomerRepository _customerRepo = CustomerRepository();
  final OrderRepository _orderRepo = OrderRepository();
  final OrderItemRepository _orderItemRepo = OrderItemRepository();

  void run() {
    bool isRunning = true;

    while (isRunning) {
      print('\n=== МАГАЗИН КЛАССИЧЕСКИХ КОСТЮМОВ ===');
      print('1. Управление категориями');
      print('2. Управление товарами');
      print('3. Управление клиентами');
      print('4. Показать всё из БД');
      print('0. Выход');
      stdout.write('Выберите действие: ');

      final choice = stdin.readLineSync()?.trim();

      switch (choice) {
        case '1':
          _manageCategories();
          break;
        case '2':
          _manageProducts();
          break;
        case '3':
          _manageCustomers();
          break;
        case '4':
          _showAllDatabase();
          break;
        case '0':
          isRunning = false;
          print('Завершение работы...');
          break;
        default:
          print('Неверный ввод.');
      }
    }
  }

  void _manageCategories() {
    print('\n-- Категории --');
    print('1. Добавить категорию');
    print('2. Показать все');
    final choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      final name = InputHelper.askString('Название категории');
      _categoryRepo.create(Category(name: name));
      print('Успешно добавлено!');
    } else if (choice == '2') {
      final items = _categoryRepo.readAll();
      for (var item in items) {
        print('ID: ${item.id} | Название: ${item.name}');
      }
    }
  }

  void _manageProducts() {
    print('\n-- Товары --');
    print('1. Добавить товар');
    print('2. Показать все');
    final choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      final catId = InputHelper.askPositiveInt('ID категории');
      final name = InputHelper.askString('Название товара');
      final desc = InputHelper.askOptionalString('Описание');
      final price = InputHelper.askPositiveDouble('Цена');
      final stock = InputHelper.askNonNegativeInt('Количество на складе');
      
      _productRepo.create(Product(
        categoryId: catId,
        name: name,
        description: desc,
        price: price,
        stock: stock,
      ));
      print('Успешно добавлено!');
    } else if (choice == '2') {
      final items = _productRepo.readAll();
      for (var item in items) {
        print('ID: ${item.id} | Кат.ID: ${item.categoryId} | Название: ${item.name} | Цена: ${item.price} | Остаток: ${item.stock}');
      }
    }
  }

  void _manageCustomers() {
    print('\n-- Клиенты --');
    print('1. Добавить клиента');
    print('2. Показать всех');
    final choice = stdin.readLineSync()?.trim();

    if (choice == '1') {
      final name = InputHelper.askString('Имя клиента');
      final phone = InputHelper.askOptionalString('Телефон');
      final email = InputHelper.askOptionalString('Email');
      
      _customerRepo.create(Customer(
        name: name,
        phone: phone,
        email: email,
      ));
      print('Успешно добавлено!');
    } else if (choice == '2') {
      final items = _customerRepo.readAll();
      for (var item in items) {
        print('ID: ${item.id} | Имя: ${item.name} | Телефон: ${item.phone ?? "-"}');
      }
    }
  }

  void _showAllDatabase() {
    print('\n=== ВСЕ ДАННЫЕ БАЗЫ ===');
    
    print('\n-- Категории --');
    for (var item in _categoryRepo.readAll()) {
      print('ID: ${item.id} | ${item.name}');
    }

    print('\n-- Товары --');
    for (var item in _productRepo.readAll()) {
      print('ID: ${item.id} | ${item.name} | Цена: ${item.price}');
    }

    print('\n-- Клиенты --');
    for (var item in _customerRepo.readAll()) {
      print('ID: ${item.id} | ${item.name} | Тел: ${item.phone ?? "-"}');
    }

    print('\n-- Заказы --');
    for (var item in _orderRepo.readAll()) {
      print('ID: ${item.id} | Клиент ID: ${item.customerId} | Дата: ${item.orderDate} | Статус: ${item.status}');
    }

    print('\n-- Позиции заказов --');
    for (var item in _orderItemRepo.readAll()) {
      print('ID: ${item.id} | Заказ ID: ${item.orderId} | Товар ID: ${item.productId} | Кол-во: ${item.quantity}');
    }
  }
}