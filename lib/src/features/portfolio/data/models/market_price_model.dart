import '../../domain/entities/market_price.dart';

class MarketPriceModel extends MarketPrice {
  const MarketPriceModel({required super.symbol, required super.ltp, required super.fetchedAt});

  factory MarketPriceModel.fromYahooJson(String symbol, Map<String, dynamic> json) {
    return MarketPriceModel(symbol: symbol, ltp: (json['regularMarketPrice'] as num).toDouble(), fetchedAt: DateTime.now());
  }
}
