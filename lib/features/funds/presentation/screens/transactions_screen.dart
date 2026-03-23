import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:colombia_financiera/core/presentation/widgets/widgets.dart';
import 'package:colombia_financiera/features/funds/presentation/providers/portfolio_provider.dart';
import 'package:colombia_financiera/features/funds/presentation/widgets/transaction_card.dart';

/// Pantalla del historial de transacciones.
///
/// Muestra todas las suscripciones y cancelaciones ordenadas por fecha.
class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(transactionsProvider);

    return transactionsAsync.when(
      data: (transactions) {
        if (transactions.isEmpty) {
          return const EmptyState(
            icon: Icons.receipt_long_outlined,
            title: 'Sin transacciones',
            subtitle:
                'Las transacciones aparecerán aquí cuando te suscribas o canceles fondos.',
          );
        }

        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(transactionsProvider),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: transactions.length,
            itemBuilder: (context, index) =>
                TransactionCard(transaction: transactions[index]),
          ),
        );
      },
      loading: () =>
          const LoadingIndicator(message: 'Cargando historial...'),
      error: (e, _) => ErrorDisplay(
        message: 'Error al cargar transacciones',
        onRetry: () => ref.invalidate(transactionsProvider),
      ),
    );
  }
}
