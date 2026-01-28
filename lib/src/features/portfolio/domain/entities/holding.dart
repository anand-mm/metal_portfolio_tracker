import '../../../../core/enums/asset_type.dart';

class Holding {
  final String symbol; // GOLDBEES, TATASILVER
  final String name; // Nippon Gold ETF
  final double quantity;
  final double avgPrice;
  final DateTime buyDate;
  final AssetType assetType;

  const Holding({
    required this.symbol,
    required this.name,
    required this.quantity,
    required this.avgPrice,
    required this.buyDate,
    required this.assetType,
  });
}
