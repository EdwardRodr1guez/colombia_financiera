import 'package:flutter_test/flutter_test.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/strategies/notifications/notification_strategy.dart';

void main() {
  group('NotificationService (Strategy Pattern)', () {
    late NotificationService service;

    setUp(() {
      service = NotificationService.withDefaults();
    });

    test('debe enviar notificación por email sin errores', () async {
      await expectLater(
        service.send(
          method: NotificationMethod.email,
          fundName: 'TEST_FUND',
          operationType: 'Suscripción',
          amount: const Money(100000),
        ),
        completes,
      );
    });

    test('debe enviar notificación por SMS sin errores', () async {
      await expectLater(
        service.send(
          method: NotificationMethod.sms,
          fundName: 'TEST_FUND',
          operationType: 'Cancelación',
          amount: const Money(50000),
        ),
        completes,
      );
    });
  });
}
