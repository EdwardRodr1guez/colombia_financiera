import 'package:flutter/material.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';
import 'package:colombia_financiera/core/presentation/widgets/widgets.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';

/// Card que muestra la información de un fondo disponible.
///
/// Incluye nombre, categoría, monto mínimo y estado de suscripción.
class FundCard extends StatelessWidget {
  final Fund fund;
  final bool isSubscribed;
  final bool canSubscribe;
  final VoidCallback? onSubscribe;
  final VoidCallback? onCancel;

  const FundCard({
    super.key,
    required this.fund,
    required this.isSubscribed,
    required this.canSubscribe,
    this.onSubscribe,
    this.onCancel,
  });

  Color get _categoryColor =>
      fund.category == FundCategory.fpv ? AppTheme.fpvColor : AppTheme.ficColor;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      accentColor: _categoryColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: categoría + estado
          Row(
            children: [
              CategoryBadge(
                label: fund.category.label,
                color: _categoryColor,
              ),
              const Spacer(),
              if (isSubscribed)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingSm + 2,
                    vertical: AppTheme.spacingXs,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppTheme.spacingLg),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 14,
                        color: AppTheme.success,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Vinculado',
                        style: TextStyle(
                          color: AppTheme.success,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),

          // Nombre del fondo
          Text(
            fund.name,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppTheme.spacingSm),

          // Categoría completa
          Text(
            fund.category.fullName,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
          ),
          const SizedBox(height: AppTheme.spacingMd),

          // Monto mínimo
          Row(
            children: [
              const Icon(
                Icons.monetization_on_outlined,
                size: 16,
                color: AppTheme.textSecondary,
              ),
              const SizedBox(width: AppTheme.spacingXs),
              Text(
                'Monto mínimo: ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              MoneyDisplay(
                amount: fund.minimumAmount.toCurrencyString(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: _categoryColor,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTheme.spacingMd),

          // Botón de acción
          SizedBox(
            width: double.infinity,
            child: isSubscribed
                ? OutlinedButton.icon(
                    onPressed: onCancel,
                    icon: const Icon(Icons.cancel_outlined, size: 18),
                    label: const Text('Cancelar vinculación'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.error,
                      side: const BorderSide(color: AppTheme.error),
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: canSubscribe ? onSubscribe : null,
                    icon: const Icon(Icons.add_circle_outline, size: 18),
                    label: const Text('Suscribirse'),
                  ),
          ),
        ],
      ),
    );
  }
}
