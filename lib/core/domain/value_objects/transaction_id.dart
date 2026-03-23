import 'package:equatable/equatable.dart';

/// Value Object que representa un identificador único de transacción.
class TransactionId extends Equatable {
  final String value;

  const TransactionId(this.value);

  @override
  List<Object?> get props => [value];

  @override
  String toString() => value;
}
