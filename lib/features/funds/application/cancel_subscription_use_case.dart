import 'package:colombia_financiera/core/domain/result.dart';
import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';
import 'package:colombia_financiera/features/funds/domain/entities/transaction.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_fund_repository.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_portfolio_repository.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_transaction_repository.dart';
import 'package:uuid/uuid.dart';

/// Caso de uso: Cancelar suscripción a un fondo.
///
/// Devuelve el monto mínimo al saldo del usuario y registra
/// la transacción de cancelación.
class CancelSubscriptionUseCase {
  final IFundRepository _fundRepository;
  final IPortfolioRepository _portfolioRepository;
  final ITransactionRepository _transactionRepository;

  const CancelSubscriptionUseCase({
    required IFundRepository fundRepository,
    required IPortfolioRepository portfolioRepository,
    required ITransactionRepository transactionRepository,
  }) : _fundRepository = fundRepository,
       _portfolioRepository = portfolioRepository,
       _transactionRepository = transactionRepository;

  /// Ejecuta la cancelación de la suscripción al fondo [fundId].
  Future<Result<Portfolio>> execute({required int fundId}) async {
    // 1. Obtener fondo para el nombre
    final fund = await _fundRepository.getById(fundId);
    if (fund == null) {
      return const Result.failure(
        FundNotFoundFailure(message: 'Fondo no encontrado'),
      );
    }

    // 2. Obtener portafolio actual
    final portfolio = await _portfolioRepository.get();

    // 3. Ejecutar cancelación en el Aggregate Root
    final result = portfolio.cancelSubscription(fundId);

    return result.fold(
      onSuccess: (newPortfolio) async {
        // 4. Persistir nuevo estado
        await _portfolioRepository.save(newPortfolio);

        // 5. Registrar transacción de cancelación
        final transaction = Transaction(
          id: TransactionId(const Uuid().v4()),
          fundId: fund.id,
          fundName: fund.name,
          type: TransactionType.cancellation,
          amount: fund.minimumAmount,
          timestamp: DateTime.now(),
        );
        await _transactionRepository.add(transaction);

        return Result.success(newPortfolio);
      },
      onFailure: (failure) async => Result.failure(failure),
    );
  }
}
