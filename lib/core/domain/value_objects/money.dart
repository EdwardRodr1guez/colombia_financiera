import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';

/// Value Object que representa un monto monetario en COP.
///
/// Inmutable por diseño. Todas las operaciones retornan una nueva instancia.
/// Encapsula la lógica de formato y validación monetaria.
class Money extends Equatable implements Comparable<Money> {
  final double amount;

  const Money(this.amount);
  //TODO: Considerar agregar algún campo para especificar la moneda, aunque por ahora solo se maneja COP.

  static const Money zero = Money(0);

  /// Crea un [Money] validando que el monto no sea negativo.
  factory Money.fromAmount(double amount) {
    if (amount < 0) {
      throw ArgumentError('El monto no puede ser negativo: $amount');
    }
    return Money(amount);
  }

  // ── Operaciones aritméticas ──────────────────────────────────

  Money operator +(Money other) => Money(amount + other.amount);

  Money operator -(Money other) {
    if (amount < other.amount) {
      throw ArgumentError('Saldo insuficiente: $amount - ${other.amount}');
    }
    return Money(amount - other.amount);
  }

  // ── Comparaciones ────────────────────────────────────────────

  bool operator >=(Money other) => amount >= other.amount;
  bool operator >(Money other) => amount > other.amount;
  bool operator <=(Money other) => amount <= other.amount;
  bool operator <(Money other) => amount < other.amount;

  @override
  int compareTo(Money other) => amount.compareTo(other.amount);

  /// Verifica si este monto es suficiente para cubrir [minimumAmount].
  bool meetsMinimum(Money minimumAmount) => amount >= minimumAmount.amount;

  // ── Formato ──────────────────────────────────────────────────

  /// Formatea el monto como moneda colombiana: COP $75.000
  String toCurrencyString() {
    final formatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: 'COP',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  /// Formato compacto: $75.000
  String toShortString() {
    final formatter = NumberFormat.currency(
      locale: 'es_CO',
      symbol: '\$',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  @override
  List<Object?> get props => [amount];

  @override
  String toString() => toCurrencyString();
}
