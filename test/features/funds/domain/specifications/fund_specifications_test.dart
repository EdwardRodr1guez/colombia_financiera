import 'package:flutter_test/flutter_test.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';
import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';
import 'package:colombia_financiera/features/funds/domain/specifications/fund_specifications.dart';

void main() {
  group('Fund Specifications', () {
    late Fund fund;
    late Portfolio richPortfolio;
    late Portfolio poorPortfolio;

    setUp(() {
      fund = Fund(
        id: 1,
        name: 'TEST_FUND',
        minimumAmount: const Money(100000),
        category: FundCategory.fpv,
      );
      richPortfolio = const Portfolio(balance: Money(500000));
      poorPortfolio = const Portfolio(balance: Money(10000));
    });

    group('SufficientBalanceSpecification', () {
      test('debe ser satisfecha con saldo suficiente', () {
        const spec = SufficientBalanceSpecification();
        expect(
          spec.isSatisfiedBy((portfolio: richPortfolio, fund: fund)),
          isTrue,
        );
      });

      test('no debe ser satisfecha con saldo insuficiente', () {
        const spec = SufficientBalanceSpecification();
        expect(
          spec.isSatisfiedBy((portfolio: poorPortfolio, fund: fund)),
          isFalse,
        );
      });
    });

    group('NotAlreadySubscribedSpecification', () {
      test('debe ser satisfecha si no está suscrito', () {
        const spec = NotAlreadySubscribedSpecification();
        expect(
          spec.isSatisfiedBy((portfolio: richPortfolio, fund: fund)),
          isTrue,
        );
      });

      test('no debe ser satisfecha si ya está suscrito', () {
        const spec = NotAlreadySubscribedSpecification();
        final result = richPortfolio.subscribe(fund);
        final subscribedPortfolio = (result as dynamic).value as Portfolio;

        expect(
          spec.isSatisfiedBy((portfolio: subscribedPortfolio, fund: fund)),
          isFalse,
        );
      });
    });

    group('CanSubscribeSpecification (compuesta)', () {
      test('debe ser satisfecha con saldo y no suscrito', () {
        final spec = CanSubscribeSpecification();
        expect(
          spec.isSatisfiedBy((portfolio: richPortfolio, fund: fund)),
          isTrue,
        );
      });

      test('no debe ser satisfecha sin saldo', () {
        final spec = CanSubscribeSpecification();
        expect(
          spec.isSatisfiedBy((portfolio: poorPortfolio, fund: fund)),
          isFalse,
        );
      });

      test('debe dar mensaje detallado de fallo', () {
        final spec = CanSubscribeSpecification();
        final context = (portfolio: poorPortfolio, fund: fund);
        final message = spec.getDetailedFailureMessage(context);
        expect(message, contains('Saldo insuficiente'));
      });
    });

    group('FundCategorySpecification', () {
      test('debe filtrar por categoría FPV', () {
        const spec = FundCategorySpecification(FundCategory.fpv);
        expect(spec.isSatisfiedBy(fund), isTrue);
      });

      test('debe rechazar categoría incorrecta', () {
        const spec = FundCategorySpecification(FundCategory.fic);
        expect(spec.isSatisfiedBy(fund), isFalse);
      });
    });
  });
}
