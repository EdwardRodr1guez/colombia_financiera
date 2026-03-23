import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';
import 'package:colombia_financiera/core/presentation/widgets/widgets.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';
import 'package:colombia_financiera/features/funds/presentation/providers/funds_provider.dart';
import 'package:colombia_financiera/features/funds/presentation/providers/portfolio_provider.dart';
import 'package:colombia_financiera/features/funds/presentation/widgets/balance_summary_card.dart';
import 'package:colombia_financiera/features/funds/presentation/widgets/fund_card.dart';
import 'package:colombia_financiera/features/funds/presentation/widgets/subscription_dialog.dart';

/// Pantalla principal: muestra saldo y lista de fondos disponibles.
class FundsScreen extends ConsumerWidget {
  const FundsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fundsAsync = ref.watch(fundsProvider);
    final portfolioAsync = ref.watch(portfolioProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(fundsProvider);
        ref.invalidate(portfolioProvider);
      },
      child: CustomScrollView(
        slivers: [
          // Balance card
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMd),
              child: const BalanceSummaryCard(),
            ),
          ),

          // Título sección
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.spacingMd + 4,
                AppTheme.spacingSm,
                AppTheme.spacingMd,
                AppTheme.spacingSm,
              ),
              child: Text(
                'Fondos disponibles',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),

          // Lista de fondos
          fundsAsync.when(
            data: (funds) => portfolioAsync.when(
              data: (portfolio) => _buildFundsList(
                context,
                ref,
                funds,
                portfolio,
              ),
              loading: () => const SliverFillRemaining(
                child: LoadingIndicator(message: 'Cargando portafolio...'),
              ),
              error: (e, _) => SliverFillRemaining(
                child: ErrorDisplay(
                  message: 'Error al cargar portafolio',
                  onRetry: () => ref.invalidate(portfolioProvider),
                ),
              ),
            ),
            loading: () => const SliverFillRemaining(
              child: LoadingIndicator(message: 'Cargando fondos...'),
            ),
            error: (e, _) => SliverFillRemaining(
              child: ErrorDisplay(
                message: 'Error al cargar fondos',
                onRetry: () => ref.invalidate(fundsProvider),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFundsList(
    BuildContext context,
    WidgetRef ref,
    List<Fund> funds,
    dynamic portfolio,
  ) {
    // Responsivo usando MediaQuery (no LayoutBuilder, que no es Sliver-compatible)
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= AppTheme.tabletBreakpoint;
    final isTablet = width >= AppTheme.mobileBreakpoint && !isDesktop;

    if (isDesktop) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingSm),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 1.2,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildFundCard(context, ref, funds[index], portfolio),
            childCount: funds.length,
          ),
        ),
      );
    }

    if (isTablet) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingSm),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) => _buildFundCard(context, ref, funds[index], portfolio),
            childCount: funds.length,
          ),
        ),
      );
    }

    // Mobile: lista vertical
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => _buildFundCard(context, ref, funds[index], portfolio),
        childCount: funds.length,
      ),
    );
  }

  Widget _buildFundCard(
    BuildContext context,
    WidgetRef ref,
    Fund fund,
    dynamic portfolio,
  ) {
    final isSubscribed = portfolio.isSubscribedTo(fund.id);
    final canSubscribe = portfolio.balance >= fund.minimumAmount;

    return FundCard(
      fund: fund,
      isSubscribed: isSubscribed,
      canSubscribe: canSubscribe,
      onSubscribe: () => _showSubscriptionDialog(context, ref, fund),
      onCancel: () => _showCancelConfirmation(context, ref, fund),
    );
  }

  Future<void> _showSubscriptionDialog(
    BuildContext context,
    WidgetRef ref,
    Fund fund,
  ) async {
    final method = await showDialog<NotificationMethod>(
      context: context,
      builder: (context) => SubscriptionDialog(fund: fund),
    );

    if (method != null && context.mounted) {
      final result = await ref.read(portfolioProvider.notifier).subscribe(
            fundId: fund.id,
            notificationMethod: method,
          );

      if (context.mounted) {
        result.fold(
          onSuccess: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Te has suscrito exitosamente a ${fund.name}. '
                        'Notificación enviada por ${method.label}.',
                      ),
                    ),
                  ],
                ),
                backgroundColor: AppTheme.success,
                duration: const Duration(seconds: 4),
              ),
            );
          },
          onFailure: (failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.error_outline, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(child: Text(failure.message)),
                  ],
                ),
                backgroundColor: AppTheme.error,
                duration: const Duration(seconds: 4),
              ),
            );
          },
        );
      }
    }
  }

  Future<void> _showCancelConfirmation(
    BuildContext context,
    WidgetRef ref,
    Fund fund,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
        ),
        title: const Text('Cancelar vinculación'),
        content: Text(
          '¿Estás seguro de cancelar tu vinculación al fondo ${fund.name}?\n\n'
          'Se te reembolsará ${fund.minimumAmount.toCurrencyString()} a tu saldo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('No, mantener'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.error,
            ),
            child: const Text('Sí, cancelar'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      final result = await ref.read(portfolioProvider.notifier).cancelSubscription(
            fundId: fund.id,
          );

      if (context.mounted) {
        result.fold(
          onSuccess: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Vinculación a ${fund.name} cancelada. '
                        'Saldo reembolsado.',
                      ),
                    ),
                  ],
                ),
                backgroundColor: AppTheme.primary,
                duration: const Duration(seconds: 3),
              ),
            );
          },
          onFailure: (failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(failure.message),
                backgroundColor: AppTheme.error,
              ),
            );
          },
        );
      }
    }
  }
}
