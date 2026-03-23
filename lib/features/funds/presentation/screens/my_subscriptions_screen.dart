import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';
import 'package:colombia_financiera/core/presentation/widgets/widgets.dart';
import 'package:colombia_financiera/features/funds/presentation/providers/portfolio_provider.dart';

/// Pantalla que muestra los fondos a los que el usuario está suscrito.
class MySubscriptionsScreen extends ConsumerWidget {
  const MySubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final portfolioAsync = ref.watch(portfolioProvider);

    return portfolioAsync.when(
      data: (portfolio) {
        if (portfolio.subscriptions.isEmpty) {
          return const EmptyState(
            icon: Icons.folder_open_outlined,
            title: 'Sin suscripciones',
            subtitle: 'Aún no te has suscrito a ningún fondo.',
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(AppTheme.spacingMd),
          itemCount: portfolio.subscriptions.length,
          itemBuilder: (context, index) {
            final sub = portfolio.subscriptions[index];
            final categoryColor = sub.category == FundCategory.fpv
                ? AppTheme.fpvColor
                : AppTheme.ficColor;

            return AppCard(
              accentColor: categoryColor,
              child: Row(
                children: [
                  // Icono
                  Container(
                    padding: const EdgeInsets.all(AppTheme.spacingSm + 2),
                    decoration: BoxDecoration(
                      color: categoryColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.account_balance,
                      color: categoryColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMd),

                  // Info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sub.fundName,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        CategoryBadge(
                          label: sub.category.label,
                          color: categoryColor,
                        ),
                      ],
                    ),
                  ),

                  // Monto
                  MoneyDisplay(
                    amount: sub.amount.toCurrencyString(),
                    color: categoryColor,
                  ),
                ],
              ),
            );
          },
        );
      },
      loading: () =>
          const LoadingIndicator(message: 'Cargando suscripciones...'),
      error: (e, _) => ErrorDisplay(
        message: 'Error al cargar suscripciones',
        onRetry: () => ref.invalidate(portfolioProvider),
      ),
    );
  }
}
