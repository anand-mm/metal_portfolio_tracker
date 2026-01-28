import 'package:hive/hive.dart';
import 'asset_type.dart';

class AssetTypeAdapter extends TypeAdapter<AssetType> {
  @override
  final int typeId = 0;

  @override
  AssetType read(BinaryReader reader) {
    return AssetType.values[reader.readInt()];
  }

  @override
  void write(BinaryWriter writer, AssetType obj) {
    writer.writeInt(obj.index);
  }
}
