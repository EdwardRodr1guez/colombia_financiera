import 'package:colombia_financiera/features/funds/domain/entities/transaction.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_transaction_repository.dart';

/// Implementación en memoria del repositorio de transacciones.
///
/// Almacena el historial de transacciones en una lista en memoria.
class InMemoryTransactionRepository implements ITransactionRepository {
  final List<Transaction> _transactions = [];

  @override
  Future<List<Transaction>> getAll() async {
    await Future.delayed(const Duration(milliseconds: 100));
    // Retorna ordenadas por fecha, más reciente primero
    final sorted = List<Transaction>.from(_transactions)
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted;
  }

  @override
  Future<void> add(Transaction transaction) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _transactions.add(transaction);
  }
}
