import '../../domain/entities/holding.dart';
import '../../domain/entities/holding_item.dart';
import '../../domain/repositories/portfolio_repository.dart';

import 'package:hive/hive.dart';
import '../models/holding_hive_model.dart';

class PortfolioRepositoryImpl implements PortfolioRepository {
  final Box<HoldingHiveModel> box;

  PortfolioRepositoryImpl(this.box);

  @override
  Future<List<HoldingItem>> getHoldings() async {
    return box.toMap().entries.map((entry) {
      final h = entry.value;
      return HoldingItem(
        key: entry.key,
        holding: Holding(
          symbol: h.symbol,
          name: h.name,
          quantity: h.quantity,
          avgPrice: h.avgPrice,
          buyDate: h.buyDate,
          assetType: h.assetType,
        ),
      );
    }).toList();
  }

  @override
  Future<void> addHolding(Holding holding) async {
    final hiveModel = HoldingHiveModel(
      symbol: holding.symbol,
      name: holding.name,
      quantity: holding.quantity,
      avgPrice: holding.avgPrice,
      buyDate: holding.buyDate,
      assetType: holding.assetType,
    );

    await box.add(hiveModel);
  }

  @override
  Future<void> updateHolding(int key, Holding holding) async {
    await box.put(
      key,
      HoldingHiveModel(
        symbol: holding.symbol,
        name: holding.name,
        quantity: holding.quantity,
        avgPrice: holding.avgPrice,
        buyDate: holding.buyDate,
        assetType: holding.assetType,
      ),
    );
  }

  @override
  Future<void> removeHolding(String symbol) async {
    final key = box.keys.firstWhere((k) => box.get(k)!.symbol == symbol, orElse: () => null);

    if (key != null) {
      await box.delete(key);
    }
  }
}
