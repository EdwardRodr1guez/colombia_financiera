import 'package:flutter/material.dart';

import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';

/// Badge de categoría (FPV / FIC) con color distintivo.
class CategoryBadge extends StatelessWidget {
  final String label;
  final Color color;

  const CategoryBadge({
    super.key,
    required this.label,
    required this.color,
  });

  /// Factory para crear badge FPV.
  factory CategoryBadge.fpv() => const CategoryBadge(
    label: 'FPV',
    color: AppTheme.fpvColor,
  );

  /// Factory para crear badge FIC.
  factory CategoryBadge.fic() => const CategoryBadge(
    label: 'FIC',
    color: AppTheme.ficColor,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingSm + 4,
        vertical: AppTheme.spacingXs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppTheme.spacingLg),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w700,
          fontSize: 11,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
