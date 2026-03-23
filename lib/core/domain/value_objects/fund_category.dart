import 'package:equatable/equatable.dart';

/// Value Object que representa la categoría de un fondo.
///
/// En el dominio financiero BTG existen dos categorías:
/// - FPV: Fondo de Pensiones Voluntarias
/// - FIC: Fondo de Inversión Colectiva
enum FundCategoryType { fpv, fic }

class FundCategory extends Equatable {
  final FundCategoryType type;

  const FundCategory._(this.type);

  static const FundCategory fpv = FundCategory._(FundCategoryType.fpv);
  static const FundCategory fic = FundCategory._(FundCategoryType.fic);

  /// Crea una categoría a partir de un string (case-insensitive).
  factory FundCategory.fromString(String value) {
    return switch (value.toUpperCase()) {
      'FPV' => FundCategory.fpv,
      'FIC' => FundCategory.fic,
      _ => throw ArgumentError('Categoría de fondo inválida: $value'),
    };
  }

  String get label => switch (type) {
    FundCategoryType.fpv => 'FPV',
    FundCategoryType.fic => 'FIC',
  };

  String get fullName => switch (type) {
    FundCategoryType.fpv => 'Fondo de Pensiones Voluntarias',
    FundCategoryType.fic => 'Fondo de Inversión Colectiva',
  };

  @override
  List<Object?> get props => [type];

  @override
  String toString() => label;
}
