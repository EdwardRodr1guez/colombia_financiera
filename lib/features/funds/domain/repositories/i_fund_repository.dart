import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';

/// Contrato del repositorio de fondos.
///
/// Define las operaciones de lectura disponibles sobre fondos.
/// La implementación concreta vive en la capa de infraestructura.
abstract class IFundRepository {
  /// Obtiene todos los fondos disponibles.
  Future<List<Fund>> getAll();

  /// Obtiene un fondo por su [id].
  Future<Fund?> getById(int id);
}
