import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:colombia_financiera/core/presentation/theme/app_theme.dart';
import 'package:colombia_financiera/core/presentation/navigation/app_shell.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar locale para formato de fechas en español
  await initializeDateFormatting('es_CO', null);

  runApp(
    const ProviderScope(
      child: ColombiaFinancieraApp(),
    ),
  );
}

/// Aplicación principal BTG Pactual - Gestión de Fondos FPV/FIC.
class ColombiaFinancieraApp extends StatelessWidget {
  const ColombiaFinancieraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'BTG Pactual - Fondos',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
