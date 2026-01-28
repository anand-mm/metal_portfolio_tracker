import '../../domain/entities/holding.dart';
import '../../../../core/enums/asset_type.dart';

class HoldingModel extends Holding {
  const HoldingModel({
    required super.symbol,
    required super.name,
    required super.quantity,
    required super.avgPrice,
    required super.buyDate,
    required super.assetType,
  });

  factory HoldingModel.fromJson(Map<String, dynamic> json) {
    return HoldingModel(
      symbol: json['symbol'],
      name: json['name'],
      quantity: json['quantity'],
      avgPrice: json['avgPrice'],
      buyDate: DateTime.parse(json['buyDate']),
      assetType: AssetType.values.byName(json['assetType']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'name': name,
      'quantity': quantity,
      'avgPrice': avgPrice,
      'buyDate': buyDate.toIso8601String(),
      'assetType': assetType.name,
    };
  }
}
