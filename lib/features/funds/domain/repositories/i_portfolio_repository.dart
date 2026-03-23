import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';

/// Contrato del repositorio del portafolio del usuario.
abstract class IPortfolioRepository {
  /// Obtiene el portafolio actual del usuario.
  Future<Portfolio> get();

  /// Persiste el estado actualizado del portafolio.
  Future<void> save(Portfolio portfolio);
}
