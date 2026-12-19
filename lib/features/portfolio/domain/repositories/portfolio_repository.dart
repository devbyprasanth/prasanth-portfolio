import '../entities/portfolio_entities.dart';

/// Domain contract for loading portfolio data (implemented in the Data layer).
abstract interface class PortfolioRepository {
  PortfolioProfileEntity getPortfolioProfile();
}
