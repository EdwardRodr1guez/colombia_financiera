import 'package:flutter/material.dart';

import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';

/// Diálogo de suscripción con selección de método de notificación.
///
/// Muestra información del fondo y permite elegir Email o SMS.
/// Valida la selección antes de confirmar.
class SubscriptionDialog extends StatefulWidget {
  final Fund fund;

  const SubscriptionDialog({super.key, required this.fund});

  @override
  State<SubscriptionDialog> createState() => _SubscriptionDialogState();
}

class _SubscriptionDialogState extends State<SubscriptionDialog> {
  NotificationMethod? _selectedMethod;
  bool _isValid = false;

  void _onMethodSelected(NotificationMethod method) {
    setState(() {
      _selectedMethod = method;
      _isValid = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.sizeOf(context).width < AppTheme.mobileBreakpoint;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: isMobile ? double.infinity : 480,
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTheme.spacingLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Icono y título
              const Icon(
                Icons.account_balance,
                size: 48,
                color: AppTheme.primary,
              ),
              const SizedBox(height: AppTheme.spacingMd),
              Text(
                'Confirmar suscripción',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppTheme.spacingLg),

              // Info del fondo
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingMd),
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                ),
                child: Column(
                  children: [
                    _InfoRow(label: 'Fondo', value: widget.fund.name),
                    const Divider(height: 16),
                    _InfoRow(label: 'Categoría', value: widget.fund.category.fullName),
                    const Divider(height: 16),
                    _InfoRow(
                      label: 'Monto',
                      value: widget.fund.minimumAmount.toCurrencyString(),
                      valueColor: AppTheme.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppTheme.spacingLg),

              // Selección de notificación
              Text(
                'Método de notificación',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppTheme.spacingSm),
              Text(
                'Selecciona cómo deseas recibir la confirmación',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: AppTheme.spacingMd),

              // Opciones de notificación
              Row(
                children: [
                  Expanded(
                    child: _NotificationOption(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      isSelected: _selectedMethod == NotificationMethod.email,
                      onTap: () => _onMethodSelected(NotificationMethod.email),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMd),
                  Expanded(
                    child: _NotificationOption(
                      icon: Icons.sms_outlined,
                      label: 'SMS',
                      isSelected: _selectedMethod == NotificationMethod.sms,
                      onTap: () => _onMethodSelected(NotificationMethod.sms),
                    ),
                  ),
                ],
              ),

              if (!_isValid && _selectedMethod == null) ...[
                const SizedBox(height: AppTheme.spacingSm),
                Text(
                  'Debes seleccionar un método de notificación',
                  style: TextStyle(
                    color: AppTheme.error,
                    fontSize: 12,
                  ),
                ),
              ],

              const SizedBox(height: AppTheme.spacingLg),

              // Botones de acción
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancelar'),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMd),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isValid
                          ? () => Navigator.of(context).pop(_selectedMethod)
                          : null,
                      child: const Text('Confirmar'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

class _NotificationOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NotificationOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(AppTheme.spacingMd),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.primary.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
            border: Border.all(
              color: isSelected ? AppTheme.primary : AppTheme.dividerColor,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                size: 32,
                color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
              ),
              const SizedBox(height: AppTheme.spacingSm),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
