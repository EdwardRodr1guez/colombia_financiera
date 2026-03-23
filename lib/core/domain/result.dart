import 'package:equatable/equatable.dart';

/// Tipo resultado para manejo funcional de errores en el dominio.
///
/// Usa [Failure] para representar errores de negocio de forma tipada,
/// evitando excepciones para flujos controlados.
sealed class Result<T> {
  const Result();

  /// Crea un resultado exitoso con [value].
  const factory Result.success(T value) = Success<T>;

  /// Crea un resultado fallido con [failure].
  const factory Result.failure(Failure failure) = Err<T>;

  /// Ejecuta [onSuccess] o [onFailure] dependiendo del resultado.
  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(Failure failure) onFailure,
  });

  bool get isSuccess;
  bool get isFailure => !isSuccess;
}

class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);

  @override
  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(Failure failure) onFailure,
  }) =>
      onSuccess(value);

  @override
  bool get isSuccess => true;
}

class Err<T> extends Result<T> {
  final Failure failure;
  const Err(this.failure);

  @override
  R fold<R>({
    required R Function(T value) onSuccess,
    required R Function(Failure failure) onFailure,
  }) =>
      onFailure(failure);

  @override
  bool get isSuccess => false;
}

/// Representa un error de dominio/negocio tipado.
class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];

  @override
  String toString() => 'Failure($code: $message)';
}

// ── Failures específicos del dominio ───────────────────────────

class InsufficientBalanceFailure extends Failure {
  const InsufficientBalanceFailure({required super.message})
      : super(code: 'INSUFFICIENT_BALANCE');
}

class MinimumAmountNotMetFailure extends Failure {
  const MinimumAmountNotMetFailure({required super.message})
      : super(code: 'MINIMUM_AMOUNT_NOT_MET');
}

class FundNotFoundFailure extends Failure {
  const FundNotFoundFailure({required super.message})
      : super(code: 'FUND_NOT_FOUND');
}

class AlreadySubscribedFailure extends Failure {
  const AlreadySubscribedFailure({required super.message})
      : super(code: 'ALREADY_SUBSCRIBED');
}

class NotSubscribedFailure extends Failure {
  const NotSubscribedFailure({required super.message})
      : super(code: 'NOT_SUBSCRIBED');
}
