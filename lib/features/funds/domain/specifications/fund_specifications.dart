import 'package:colombia_financiera/core/domain/specifications/specification.dart';
import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';
import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';

/// Especificación: el saldo del portafolio cubre el monto mínimo del fondo.
class SufficientBalanceSpecification extends Specification<({Portfolio portfolio, Fund fund})> {
  const SufficientBalanceSpecification();

  @override
  bool isSatisfiedBy(({Portfolio portfolio, Fund fund}) entity) =>
      entity.portfolio.balance >= entity.fund.minimumAmount;

  @override
  String get failureMessage => 'Saldo insuficiente para la vinculación';
}

/// Especificación: el usuario NO está suscrito al fondo.
class NotAlreadySubscribedSpecification extends Specification<({Portfolio portfolio, Fund fund})> {
  const NotAlreadySubscribedSpecification();

  @override
  bool isSatisfiedBy(({Portfolio portfolio, Fund fund}) entity) =>
      !entity.portfolio.isSubscribedTo(entity.fund.id);

  @override
  String get failureMessage => 'Ya estás vinculado a este fondo';
}

/// Especificación: el fondo pertenece a una categoría específica.
class FundCategorySpecification extends Specification<Fund> {
  final FundCategory requiredCategory;

  const FundCategorySpecification(this.requiredCategory);

  @override
  bool isSatisfiedBy(Fund entity) => entity.category == requiredCategory;

  @override
  String get failureMessage =>
      'El fondo no pertenece a la categoría ${requiredCategory.label}';
}

/// Especificación compuesta: puede suscribirse a un fondo.
///
/// Combina [SufficientBalanceSpecification] AND [NotAlreadySubscribedSpecification].
class CanSubscribeSpecification extends Specification<({Portfolio portfolio, Fund fund})> {
  final _balanceSpec = const SufficientBalanceSpecification();
  final _notSubscribedSpec = const NotAlreadySubscribedSpecification();

  CanSubscribeSpecification();

  @override
  bool isSatisfiedBy(({Portfolio portfolio, Fund fund}) entity) =>
      _notSubscribedSpec.isSatisfiedBy(entity) &&
      _balanceSpec.isSatisfiedBy(entity);

  @override
  String get failureMessage =>
      'No se puede realizar la vinculación al fondo';

  /// Retorna el mensaje de fallo específico evaluando cada regla.
  String getDetailedFailureMessage(({Portfolio portfolio, Fund fund}) entity) {
    if (!_notSubscribedSpec.isSatisfiedBy(entity)) {
      return _notSubscribedSpec.failureMessage;
    }
    if (!_balanceSpec.isSatisfiedBy(entity)) {
      return _balanceSpec.failureMessage;
    }
    return failureMessage;
  }
}
