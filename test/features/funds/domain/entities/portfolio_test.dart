import 'package:flutter_test/flutter_test.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';
import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';

void main() {
  group('Portfolio Aggregate Root', () {
    late Portfolio portfolio;
    late Fund cheapFund;
    late Fund expensiveFund;

    setUp(() {
      portfolio = Portfolio.initial();
      cheapFund = Fund(
        id: 1,
        name: 'TEST_FUND_CHEAP',
        minimumAmount: const Money(50000),
        category: FundCategory.fic,
      );
      expensiveFund = Fund(
        id: 2,
        name: 'TEST_FUND_EXPENSIVE',
        minimumAmount: const Money(600000),
        category: FundCategory.fpv,
      );
    });

    test('debe iniciar con saldo de COP 500.000', () {
      expect(portfolio.balance, equals(const Money(500000)));
    });

    test('debe iniciar sin suscripciones', () {
      expect(portfolio.subscriptions, isEmpty);
    });

    test('debe suscribirse a un fondo exitosamente', () {
      final result = portfolio.subscribe(cheapFund);
      expect(result.isSuccess, isTrue);

      result.fold(
        onSuccess: (newPortfolio) {
          expect(newPortfolio.balance, equals(const Money(450000)));
          expect(newPortfolio.subscriptions.length, 1);
          expect(newPortfolio.isSubscribedTo(cheapFund.id), isTrue);
        },
        onFailure: (_) => fail('No debería fallar'),
      );
    });

    test('debe fallar si el saldo es insuficiente', () {
      final result = portfolio.subscribe(expensiveFund);
      expect(result.isFailure, isTrue);
    });

    test('debe fallar si ya está suscrito', () {
      final firstResult = portfolio.subscribe(cheapFund);
      final newPortfolio =
          (firstResult as dynamic).value as Portfolio;

      final secondResult = newPortfolio.subscribe(cheapFund);
      expect(secondResult.isFailure, isTrue);
    });

    test('debe cancelar suscripción y devolver saldo', () {
      // Suscribirse primero
      final subResult = portfolio.subscribe(cheapFund);
      final subscribedPortfolio =
          (subResult as dynamic).value as Portfolio;

      // Cancelar
      final cancelResult =
          subscribedPortfolio.cancelSubscription(cheapFund.id);
      expect(cancelResult.isSuccess, isTrue);

      cancelResult.fold(
        onSuccess: (finalPortfolio) {
          expect(finalPortfolio.balance, equals(const Money(500000)));
          expect(finalPortfolio.subscriptions, isEmpty);
          expect(finalPortfolio.isSubscribedTo(cheapFund.id), isFalse);
        },
        onFailure: (_) => fail('No debería fallar'),
      );
    });

    test('debe fallar al cancelar si no está suscrito', () {
      final result = portfolio.cancelSubscription(99);
      expect(result.isFailure, isTrue);
    });

    test('debe permitir múltiples suscripciones', () {
      final fund2 = Fund(
        id: 3,
        name: 'TEST_FUND_2',
        minimumAmount: const Money(75000),
        category: FundCategory.fpv,
      );

      final result1 = portfolio.subscribe(cheapFund);
      final p1 = (result1 as dynamic).value as Portfolio;

      final result2 = p1.subscribe(fund2);
      final p2 = (result2 as dynamic).value as Portfolio;

      expect(p2.subscriptions.length, 2);
      expect(p2.balance, equals(const Money(375000)));
    });
  });
}
