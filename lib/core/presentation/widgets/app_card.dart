import 'package:flutter/material.dart';

import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';

/// Card reutilizable con estilo corporativo.
///
/// Soporta header con color de categoría, contenido y acciones.
class AppCard extends StatelessWidget {
  final Widget child;
  final Color? accentColor;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  const AppCard({
    super.key,
    required this.child,
    this.accentColor,
    this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Barra de color superior (indicador de categoría)
            if (accentColor != null)
              Container(
                height: 4,
                color: accentColor,
              ),
            Padding(
              padding: padding ??
                  const EdgeInsets.all(AppTheme.spacingMd),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
