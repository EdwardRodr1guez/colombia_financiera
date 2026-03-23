import 'package:equatable/equatable.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';

/// Entidad que representa una suscripción activa a un fondo.
class ActiveSubscription extends Equatable {
  final int fundId;
  final String fundName;
  final Money amount;
  final FundCategory category;
  final DateTime subscribedAt;

  const ActiveSubscription({
    required this.fundId,
    required this.fundName,
    required this.amount,
    required this.category,
    required this.subscribedAt,
  });

  @override
  List<Object?> get props => [fundId, fundName, amount, category, subscribedAt];
}
