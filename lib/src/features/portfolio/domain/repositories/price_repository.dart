import '../entities/market_price.dart';

abstract class PriceRepository {
  Future<MarketPrice> getPrice(String symbol);
}
