import 'package:hive/hive.dart';
import '../../../../core/enums/asset_type.dart';

part 'holding_hive_model.g.dart';

@HiveType(typeId: 1)
class HoldingHiveModel extends HiveObject {
  @HiveField(0)
  String symbol;

  @HiveField(1)
  String name;

  @HiveField(2)
  double quantity;

  @HiveField(3)
  double avgPrice;

  @HiveField(4)
  DateTime buyDate;

  @HiveField(5)
  AssetType assetType;

  HoldingHiveModel({
    required this.symbol,
    required this.name,
    required this.quantity,
    required this.avgPrice,
    required this.buyDate,
    required this.assetType,
  });
}
