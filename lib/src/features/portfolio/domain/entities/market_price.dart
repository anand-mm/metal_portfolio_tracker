class MarketPrice {
  final String symbol;
  final double ltp;
  final DateTime fetchedAt;

  const MarketPrice({
    required this.symbol,
    required this.ltp,
    required this.fetchedAt,
  });
}
