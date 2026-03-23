import 'package:flutter/material.dart';

import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';

/// Widget reutilizable que muestra un monto monetario con estilo.
class MoneyDisplay extends StatelessWidget {
  final String amount;
  final TextStyle? style;
  final Color? color;
  final bool large;

  const MoneyDisplay({
    super.key,
    required this.amount,
    this.style,
    this.color,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final defaultStyle = large
        ? Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: color ?? AppTheme.textPrimary,
            )
        : Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: color ?? AppTheme.textPrimary,
            );

    return Text(
      amount,
      style: style ?? defaultStyle,
    );
  }
}
