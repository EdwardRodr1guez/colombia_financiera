/// Patrón Specification: encapsula reglas de negocio evaluables.
///
/// Permite componer reglas complejas usando operadores lógicos (and, or, not).
/// Cada especificación es inmutable y reutilizable.
abstract class Specification<T> {
  const Specification();

  /// Evalúa si [entity] satisface esta especificación.
  bool isSatisfiedBy(T entity);

  /// Retorna un mensaje descriptivo cuando la especificación NO se cumple.
  String get failureMessage;

  /// Combina dos especificaciones con AND lógico.
  Specification<T> and(Specification<T> other) =>
      _AndSpecification<T>(this, other);

  /// Combina dos especificaciones con OR lógico.
  Specification<T> or(Specification<T> other) =>
      _OrSpecification<T>(this, other);

  /// Niega esta especificación.
  Specification<T> not() => _NotSpecification<T>(this);
}

class _AndSpecification<T> extends Specification<T> {
  final Specification<T> _left;
  final Specification<T> _right;

  const _AndSpecification(this._left, this._right);

  @override
  bool isSatisfiedBy(T entity) =>
      _left.isSatisfiedBy(entity) && _right.isSatisfiedBy(entity);

  @override
  String get failureMessage =>
      '${_left.failureMessage} y ${_right.failureMessage}';
}

class _OrSpecification<T> extends Specification<T> {
  final Specification<T> _left;
  final Specification<T> _right;

  const _OrSpecification(this._left, this._right);

  @override
  bool isSatisfiedBy(T entity) =>
      _left.isSatisfiedBy(entity) || _right.isSatisfiedBy(entity);

  @override
  String get failureMessage =>
      '${_left.failureMessage} o ${_right.failureMessage}';
}

class _NotSpecification<T> extends Specification<T> {
  final Specification<T> _spec;

  const _NotSpecification(this._spec);

  @override
  bool isSatisfiedBy(T entity) => !_spec.isSatisfiedBy(entity);

  @override
  String get failureMessage => 'No debe cumplir: ${_spec.failureMessage}';
}
