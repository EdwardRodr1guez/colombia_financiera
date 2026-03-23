import 'package:colombia_financiera/features/funds/domain/entities/transaction.dart';

/// Contrato del repositorio de transacciones.
abstract class ITransactionRepository {
  /// Obtiene todas las transacciones ordenadas por fecha (más reciente primero).
  Future<List<Transaction>> getAll();

  /// Agrega una nueva transacción al historial.
  Future<void> add(Transaction transaction);
}
