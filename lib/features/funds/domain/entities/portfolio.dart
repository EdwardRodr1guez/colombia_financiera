import 'package:equatable/equatable.dart';

import 'package:colombia_financiera/core/domain/result.dart';
import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/active_subscription.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';

/// Aggregate Root que encapsula el portafolio del usuario.
///
/// Maneja el saldo disponible y las suscripciones activas.
/// Toda mutación de estado pasa por este agregado, garantizando
/// la consistencia de las reglas de negocio.
class Portfolio extends Equatable {
  final Money balance;
  final List<ActiveSubscription> subscriptions;

  const Portfolio({
    required this.balance,
    this.subscriptions = const [],
  });

  /// Saldo inicial del usuario según requerimientos.
  static const Money initialBalance = Money(500000);

  /// Portafolio vacío con saldo inicial.
  static Portfolio initial() => Portfolio(
    balance: initialBalance,
    subscriptions: const [],
  );

  /// Verifica si el usuario está suscrito a un fondo.
  bool isSubscribedTo(int fundId) =>
      subscriptions.any((s) => s.fundId == fundId);

  /// Obtiene la suscripción activa para un fondo, si existe.
  ActiveSubscription? getSubscription(int fundId) {
    try {
      return subscriptions.firstWhere((s) => s.fundId == fundId);
    } catch (_) {
      return null;
    }
  }

  /// Intenta suscribir al usuario a un [fund].
  ///
  /// Valida:
  /// 1. Que no esté ya suscrito.
  /// 2. Que el saldo cubra el monto mínimo del fondo.
  ///
  /// Retorna un nuevo [Portfolio] con el saldo reducido y la suscripción añadida.
  Result<Portfolio> subscribe(Fund fund) {
    if (isSubscribedTo(fund.id)) {
      return Result.failure(
        AlreadySubscribedFailure(
          message: 'Ya estás vinculado al fondo ${fund.name}',
        ),
      );
    }

    if (balance < fund.minimumAmount) {
      return Result.failure(
        InsufficientBalanceFailure(
          message:
              'No tienes saldo disponible para vincularte al fondo ${fund.name}. '
              'Saldo: ${balance.toCurrencyString()}, '
              'Mínimo: ${fund.minimumAmount.toCurrencyString()}',
        ),
      );
    }

    final newSubscription = ActiveSubscription(
      fundId: fund.id,
      fundName: fund.name,
      amount: fund.minimumAmount,
      category: fund.category,
      subscribedAt: DateTime.now(),
    );

    return Result.success(
      Portfolio(
        balance: balance - fund.minimumAmount,
        subscriptions: [...subscriptions, newSubscription],
      ),
    );
  }

  /// Cancela la suscripción a un fondo y devuelve el monto al saldo.
  ///
  /// Retorna un nuevo [Portfolio] con el saldo incrementado y la suscripción removida.
  Result<Portfolio> cancelSubscription(int fundId) {
    final subscription = getSubscription(fundId);
    if (subscription == null) {
      return Result.failure(
        NotSubscribedFailure(
          message: 'No estás vinculado a este fondo',
        ),
      );
    }

    return Result.success(
      Portfolio(
        balance: balance + subscription.amount,
        subscriptions:
            subscriptions.where((s) => s.fundId != fundId).toList(),
      ),
    );
  }

  @override
  List<Object?> get props => [balance, subscriptions];
}
