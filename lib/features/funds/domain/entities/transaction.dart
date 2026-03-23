import 'package:equatable/equatable.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';

/// Tipo de transacción en el sistema de fondos.
enum TransactionType { subscription, cancellation }

/// Entidad que representa una transacción realizada por el usuario.
///
/// Registra suscripciones y cancelaciones con su timestamp,
/// monto involucrado y método de notificación (solo para suscripciones).
class Transaction extends Equatable {
  final TransactionId id;
  final int fundId;
  final String fundName;
  final TransactionType type;
  final Money amount;
  final DateTime timestamp;
  final NotificationMethod? notificationMethod;

  const Transaction({
    required this.id,
    required this.fundId,
    required this.fundName,
    required this.type,
    required this.amount,
    required this.timestamp,
    this.notificationMethod,
  });

  bool get isSubscription => type == TransactionType.subscription;
  bool get isCancellation => type == TransactionType.cancellation;

  String get typeLabel => switch (type) {
    TransactionType.subscription => 'Suscripción',
    TransactionType.cancellation => 'Cancelación',
  };

  @override
  List<Object?> get props => [
    id,
    fundId,
    fundName,
    type,
    amount,
    timestamp,
    notificationMethod,
  ];

  @override
  String toString() => 'Transaction($id: $typeLabel - $fundName)';
}
