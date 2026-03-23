import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:colombia_financiera/core/domain/result.dart';
import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';
import 'package:colombia_financiera/features/funds/domain/entities/transaction.dart';
import 'package:colombia_financiera/features/funds/presentation/providers/dependency_providers.dart';

// ── Estado del portafolio ─────────────────────────────────────

/// Notifier que maneja el estado del portafolio del usuario.
///
/// Centraliza las operaciones de suscripción y cancelación,
/// delegando la lógica de negocio a los casos de uso.
class PortfolioNotifier extends AsyncNotifier<Portfolio> {
  @override
  Future<Portfolio> build() async {
    final repository = ref.watch(portfolioRepositoryProvider);
    return repository.get();
  }

  /// Suscribe al usuario a un fondo.
  Future<Result<Portfolio>> subscribe({
    required int fundId,
    required NotificationMethod notificationMethod,
  }) async {
    state = const AsyncValue.loading();

    final useCase = ref.read(subscribeToFundUseCaseProvider);
    final result = await useCase.execute(
      fundId: fundId,
      notificationMethod: notificationMethod,
    );

    result.fold(
      onSuccess: (portfolio) {
        state = AsyncValue.data(portfolio);
        // Invalidar transacciones para refrescar el historial
        ref.invalidate(transactionsProvider);
      },
      onFailure: (failure) {
        // Restaurar el estado previo y propagar el error
        _reloadPortfolio();
      },
    );

    return result;
  }

  /// Cancela la suscripción a un fondo.
  Future<Result<Portfolio>> cancelSubscription({
    required int fundId,
  }) async {
    state = const AsyncValue.loading();

    final useCase = ref.read(cancelSubscriptionUseCaseProvider);
    final result = await useCase.execute(fundId: fundId);

    result.fold(
      onSuccess: (portfolio) {
        state = AsyncValue.data(portfolio);
        ref.invalidate(transactionsProvider);
      },
      onFailure: (failure) {
        _reloadPortfolio();
      },
    );

    return result;
  }

  Future<void> _reloadPortfolio() async {
    final repository = ref.read(portfolioRepositoryProvider);
    final portfolio = await repository.get();
    state = AsyncValue.data(portfolio);
  }
}

final portfolioProvider =
    AsyncNotifierProvider<PortfolioNotifier, Portfolio>(PortfolioNotifier.new);

// ── Transacciones ─────────────────────────────────────────────

/// Provider que obtiene el historial de transacciones.
final transactionsProvider = FutureProvider<List<Transaction>>((ref) async {
  final repository = ref.watch(transactionRepositoryProvider);
  return repository.getAll();
});
