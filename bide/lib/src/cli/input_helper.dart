import 'dart:io';
import '../domain/validators/text_validator.dart';
import '../domain/validators/number_validator.dart';
import '../domain/validators/date_validator.dart';

class InputHelper {
  static String askString(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync();
      if (isValidText(input)) {
        return input!.trim();
      }
      print('Ошибка: поле не может быть пустым.');
    }
  }

  static String? askOptionalString(String prompt) {
    stdout.write('$prompt (Enter для пропуска): ');
    final input = stdin.readLineSync();
    if (input == null || input.trim().isEmpty) {
      return null;
    }
    return input.trim();
  }

  static int askPositiveInt(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync();
      final number = int.tryParse(input?.trim() ?? '');
      if (isPositiveNumber(number)) {
        return number!;
      }
      print('Ошибка: введите целое число больше нуля.');
    }
  }

  static int askNonNegativeInt(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync();
      final number = int.tryParse(input?.trim() ?? '');
      if (isNonNegativeInt(number)) {
        return number!;
      }
      print('Ошибка: введите целое число больше или равное нулю.');
    }
  }

  static double askPositiveDouble(String prompt) {
    while (true) {
      stdout.write('$prompt: ');
      final input = stdin.readLineSync();
      final number = double.tryParse(input?.trim() ?? '');
      if (isPositiveNumber(number)) {
        return number!;
      }
      print('Ошибка: введите число больше нуля.');
    }
  }

  static String askDate(String prompt) {
    while (true) {
      stdout.write('$prompt (ГГГГ-ММ-ДД): ');
      final input = stdin.readLineSync();
      if (isValidDateTime(input)) {
        return input!.trim();
      }
      print('Ошибка: неверный формат даты.');
    }
  }
}