import 'package:flutter_test/flutter_test.dart';
import 'package:string_calculator_kata/string_calculator.dart';

void main() {
  group('StringCalculator.add', () {
    final StringCalculator calculator = StringCalculator();

    test('returns 0 for empty string', () {
      expect(calculator.add(''), 0);
    });

    test('returns single number for one value', () {
      expect(calculator.add('1'), 1);
    });

    test('sums two comma-separated numbers', () {
      expect(calculator.add('1,5'), 6);
    });

    test('handles any amount of numbers', () {
      expect(calculator.add('1,2,3,4,5'), 15);
    });

    test('supports new lines between numbers', () {
      expect(calculator.add('1\n2,3'), 6);
    });

    test('supports custom single-char delimiter', () {
      expect(calculator.add('//;\n1;2'), 3);
    });

    test('supports custom multi-char delimiter using brackets', () {
      expect(calculator.add('//[***]\n1***2***3'), 6);
    });

    test('throws on negative with message listing negatives', () {
      expect(
        () => calculator.add('1,-2,3,-4'),
        throwsA(isA<FormatException>().having(
          (e) => e.message,
          'message',
          'negative numbers not allowed -2,-4',
        )),
      );
    });
  });
}


