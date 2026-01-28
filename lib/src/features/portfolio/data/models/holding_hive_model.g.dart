// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'holding_hive_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class HoldingHiveModelAdapter extends TypeAdapter<HoldingHiveModel> {
  @override
  final int typeId = 1;

  @override
  HoldingHiveModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return HoldingHiveModel(
      symbol: fields[0] as String,
      name: fields[1] as String,
      quantity: fields[2] as double,
      avgPrice: fields[3] as double,
      buyDate: fields[4] as DateTime,
      assetType: fields[5] as AssetType,
    );
  }

  @override
  void write(BinaryWriter writer, HoldingHiveModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.symbol)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.quantity)
      ..writeByte(3)
      ..write(obj.avgPrice)
      ..writeByte(4)
      ..write(obj.buyDate)
      ..writeByte(5)
      ..write(obj.assetType);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HoldingHiveModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
