import 'package:test/test.dart';
import 'package:bide/src/domain/validators/text_validator.dart';
import 'package:bide/src/domain/validators/number_validator.dart';
import 'package:bide/src/domain/validators/date_validator.dart';

void main() {
  group('Validation Tests', () {
    test('Text Validator', () {
      expect(isValidText('   '), isFalse);
      expect(isValidText(null), isFalse);
      expect(isValidText('Костюм-тройка'), isTrue);
    });

    test('Number Validator', () {
      expect(isPositiveNumber(0), isFalse);
      expect(isPositiveNumber(-10.5), isFalse);
      expect(isPositiveNumber(1500.50), isTrue);

      expect(isNonNegativeInt(-5), isFalse);
      expect(isNonNegativeInt(0), isTrue);
      expect(isNonNegativeInt(10), isTrue);
    });

    test('Date Validator', () {
      expect(isValidDateTime('not-a-date'), isFalse);
      expect(isValidDateTime('2026-05-19'), isTrue);
    });
  });
} 