import 'package:colombia_financiera/features/funds/domain/entities/portfolio.dart';
import 'package:colombia_financiera/features/funds/domain/repositories/i_portfolio_repository.dart';

/// Implementación en memoria del repositorio del portafolio.
///
/// Mantiene el estado del portafolio en memoria.
/// En producción se reemplazaría por persistencia local o API.
class InMemoryPortfolioRepository implements IPortfolioRepository {
  Portfolio _portfolio = Portfolio.initial();

  @override
  Future<Portfolio> get() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _portfolio;
  }

  @override
  Future<void> save(Portfolio portfolio) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _portfolio = portfolio;
  }
}
