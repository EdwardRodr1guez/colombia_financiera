import 'package:flutter/material.dart';

import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';

/// Widget wrapper responsivo que adapta el layout según el ancho disponible.
///
/// Usa [LayoutBuilder] internamente para determinar el breakpoint
/// y ejecuta el builder correspondiente.
class ResponsiveLayout extends StatelessWidget {
  /// Builder para pantallas móviles (< 600px).
  final Widget Function(BuildContext context, BoxConstraints constraints) mobile;

  /// Builder para pantallas tablet (600-900px).
  final Widget Function(BuildContext context, BoxConstraints constraints)? tablet;

  /// Builder para pantallas desktop (> 900px).
  final Widget Function(BuildContext context, BoxConstraints constraints)? desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  /// Determina si el contexto actual es móvil.
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < AppTheme.mobileBreakpoint;

  /// Determina si el contexto actual es tablet.
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= AppTheme.mobileBreakpoint && width < AppTheme.tabletBreakpoint;
  }

  /// Determina si el contexto actual es desktop.
  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppTheme.tabletBreakpoint;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= AppTheme.tabletBreakpoint) {
          return desktop?.call(context, constraints) ??
              tablet?.call(context, constraints) ??
              mobile(context, constraints);
        }

        if (constraints.maxWidth >= AppTheme.mobileBreakpoint) {
          return tablet?.call(context, constraints) ??
              mobile(context, constraints);
        }

        return mobile(context, constraints);
      },
    );
  }
}
