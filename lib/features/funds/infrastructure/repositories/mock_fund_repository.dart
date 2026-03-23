import 'package:colombia_financiera/core/domain/value_objects/value_objects.dart';
import 'package:colombia_financiera/features/funds/domain/entities/fund.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_fund_repository.dart';

/// Implementación mock del repositorio de fondos.
///
/// Simula una API REST devolviendo datos estáticos.
/// En producción se reemplazaría por una implementación HTTP.
class MockFundRepository implements IFundRepository {
  /// Datos semilla según requerimientos del caso de negocio BTG.
  static final List<Fund> _funds = [
    Fund(
      id: 1,
      name: 'FPV_BTG_PACTUAL_RECAUDADORA',
      minimumAmount: const Money(75000),
      category: FundCategory.fpv,
    ),
    Fund(
      id: 2,
      name: 'FPV_BTG_PACTUAL_ECOPETROL',
      minimumAmount: const Money(125000),
      category: FundCategory.fpv,
    ),
    Fund(
      id: 3,
      name: 'DEUDAPRIVADA',
      minimumAmount: const Money(50000),
      category: FundCategory.fic,
    ),
    Fund(
      id: 4,
      name: 'FDO-ACCIONES',
      minimumAmount: const Money(250000),
      category: FundCategory.fic,
    ),
    Fund(
      id: 5,
      name: 'FPV_BTG_PACTUAL_DINAMICA',
      minimumAmount: const Money(100000),
      category: FundCategory.fpv,
    ),
  ];

  @override
  Future<List<Fund>> getAll() async {
    // Simula latencia de red
    await Future.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_funds);
  }

  @override
  Future<Fund?> getById(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _funds.firstWhere((f) => f.id == id);
    } catch (_) {
      return null;
    }
  }
}
