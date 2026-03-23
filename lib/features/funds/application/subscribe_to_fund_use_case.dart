import 'package:colombia_financiera/core/domain/result.dart';
import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';
import 'package:colombia_financiera/features/funds/domain/entities/transaction.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_fund_repository.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_portfolio_repository.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_transaction_repository.dart';
import 'package:colombia_financiera/features/funds/domain/strategies/notifications/notification_strategy.dart';
import 'package:colombia_financiera/features/funds/domain/specifications/fund_specifications.dart';
import 'package:uuid/uuid.dart';

/// Caso de uso: Suscribirse a un fondo.
///
/// Orquesta la validación con Specifications, la mutación del Portfolio
/// (Aggregate Root), la persistencia y la notificación (Strategy).
class SubscribeToFundUseCase {
  final IFundRepository _fundRepository;
  final IPortfolioRepository _portfolioRepository;
  final ITransactionRepository _transactionRepository;
  final NotificationService _notificationService;

  const SubscribeToFundUseCase({
    required IFundRepository fundRepository,
    required IPortfolioRepository portfolioRepository,
    required ITransactionRepository transactionRepository,
    required NotificationService notificationService,
  }) : _fundRepository = fundRepository,
       _portfolioRepository = portfolioRepository,
       _transactionRepository = transactionRepository,
       _notificationService = notificationService;

  /// Ejecuta la suscripción al fondo [fundId] con método de notificación [method].
  Future<Result<Portfolio>> execute({
    required int fundId,
    required NotificationMethod notificationMethod,
  }) async {
    // 1. Obtener fondo
    final fund = await _fundRepository.getById(fundId);
    if (fund == null) {
      return const Result.failure(
        FundNotFoundFailure(message: 'Fondo no encontrado'),
      );
    }

    // 2. Obtener portafolio actual
    final portfolio = await _portfolioRepository.get();

    // 3. Validar con Specification
    final spec = CanSubscribeSpecification();
    final context = (portfolio: portfolio, fund: fund);
    if (!spec.isSatisfiedBy(context)) {
      return Result.failure(
        Failure(message: spec.getDetailedFailureMessage(context)),
      );
    }

    // 4. Ejecutar operación en el Aggregate Root
    final result = portfolio.subscribe(fund);

    return result.fold(
      onSuccess: (newPortfolio) async {
        // 5. Persistir nuevo estado
        await _portfolioRepository.save(newPortfolio);

        // 6. Registrar transacción
        final transaction = Transaction(
          id: TransactionId(const Uuid().v4()),
          fundId: fund.id,
          fundName: fund.name,
          type: TransactionType.subscription,
          amount: fund.minimumAmount,
          timestamp: DateTime.now(),
          notificationMethod: notificationMethod,
        );
        await _transactionRepository.add(transaction);

        // 7. Enviar notificación (Strategy)
        await _notificationService.send(
          method: notificationMethod,
          fundName: fund.name,
          operationType: 'Suscripción',
          amount: fund.minimumAmount,
        );

        return Result.success(newPortfolio);
      },
      onFailure: (failure) async => Result.failure(failure),
    );
  }
}
