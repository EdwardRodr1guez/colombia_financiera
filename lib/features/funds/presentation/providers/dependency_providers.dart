import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:colombia_financiera/features/funds/domain/repositories/i_fund_repository.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_portfolio_repository.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_transaction_repository.dart';
import 'package:colombia_financiera/features/funds/domain/strategies/notifications/notification_strategy.dart';
import 'package:colombia_financiera/features/funds/infrastructure/repositories/mock_fund_repository.dart';
import 'package:colombia_financiera/features/funds/infrastructure/repositories/in_memory_portfolio_repository.dart';
import 'package:colombia_financiera/features/funds/infrastructure/repositories/in_memory_transaction_repository.dart';
import 'package:colombia_financiera/features/funds/application/subscribe_to_fund_use_case.dart';
import 'package:colombia_financiera/features/funds/application/cancel_subscription_use_case.dart';

// ── Repositorios (Singleton) ──────────────────────────────────

final fundRepositoryProvider = Provider<IFundRepository>(
  (ref) => MockFundRepository(),
);

final portfolioRepositoryProvider = Provider<IPortfolioRepository>(
  (ref) => InMemoryPortfolioRepository(),
);

final transactionRepositoryProvider = Provider<ITransactionRepository>(
  (ref) => InMemoryTransactionRepository(),
);

// ── Servicios ─────────────────────────────────────────────────

final notificationServiceProvider = Provider<NotificationService>(
  (ref) => NotificationService.withDefaults(),
);

// ── Casos de uso ──────────────────────────────────────────────

final subscribeToFundUseCaseProvider = Provider<SubscribeToFundUseCase>(
  (ref) => SubscribeToFundUseCase(
    fundRepository: ref.watch(fundRepositoryProvider),
    portfolioRepository: ref.watch(portfolioRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
    notificationService: ref.watch(notificationServiceProvider),
  ),
);

final cancelSubscriptionUseCaseProvider = Provider<CancelSubscriptionUseCase>(
  (ref) => CancelSubscriptionUseCase(
    fundRepository: ref.watch(fundRepositoryProvider),
    portfolioRepository: ref.watch(portfolioRepositoryProvider),
    transactionRepository: ref.watch(transactionRepositoryProvider),
  ),
);



//TODO: en una app real, los repositorios podrían ser StateNotifiers o ChangeNotifiers para exponer streams de datos reactivos. Aquí se simplifica a Providers puros para enfocarnos en la arquitectura y el dominio y no nos preocupamos por el estado mutable o la reactividad.