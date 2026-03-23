import 'package:flutter_test/flutter_test.dart';

import 'package:colombia_financiera/core/domain/value_objects/money.dart';

void main() {
  group('Money Value Object', () {
    test('debe crear un Money con monto válido', () {
      const money = Money(100000);
      expect(money.amount, 100000);
    });

    test('Money.zero debe ser 0', () {
      expect(Money.zero.amount, 0);
    });

    test('debe sumar dos Money correctamente', () {
      const a = Money(100000);
      const b = Money(50000);
      final result = a + b;
      expect(result.amount, 150000);
    });

    test('debe restar dos Money correctamente', () {
      const a = Money(100000);
      const b = Money(30000);
      final result = a - b;
      expect(result.amount, 70000);
    });

    test('debe lanzar error al restar más de lo disponible', () {
      const a = Money(10000);
      const b = Money(50000);
      expect(() => a - b, throwsArgumentError);
    });

    test('debe comparar correctamente', () {
      const a = Money(100000);
      const b = Money(50000);
      expect(a > b, isTrue);
      expect(a >= b, isTrue);
      expect(b < a, isTrue);
      expect(a.meetsMinimum(b), isTrue);
      expect(b.meetsMinimum(a), isFalse);
    });

    test('debe formatear como moneda COP', () {
      const money = Money(500000);
      final formatted = money.toCurrencyString();
      // El formato debe contener COP y el monto
      expect(formatted, contains('COP'));
      expect(formatted, contains('500'));
    });

    test('debe ser equatable', () {
      const a = Money(100000);
      const b = Money(100000);
      expect(a, equals(b));
    });

    test('fromAmount debe rechazar montos negativos', () {
      expect(() => Money.fromAmount(-100), throwsArgumentError);
    });
  });
}
