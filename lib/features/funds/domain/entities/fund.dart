import 'package:equatable/equatable.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';

/// Entidad que representa un fondo de inversión disponible.
///
/// Un fondo es inmutable desde la perspectiva del cliente.
/// Tiene un monto mínimo de vinculación y pertenece a una categoría.
class Fund extends Equatable {
  final int id;
  final String name;
  final Money minimumAmount;
  final FundCategory category;

  const Fund({
    required this.id,
    required this.name,
    required this.minimumAmount,
    required this.category,
  });

  @override
  List<Object?> get props => [id, name, minimumAmount, category];

  @override
  String toString() => 'Fund($id: $name - ${category.label})';
}
