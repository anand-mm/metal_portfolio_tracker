import '../entities/holding.dart';
import '../entities/holding_item.dart';

abstract class PortfolioRepository {
  Future<List<HoldingItem>> getHoldings();
  Future<void> addHolding(Holding holding);
  Future<void> removeHolding(String symbol);
  Future<void> updateHolding(int key, Holding holding);
}
