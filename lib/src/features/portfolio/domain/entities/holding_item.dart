import 'holding.dart';

class HoldingItem {
  final int key;       // Hive key
  final Holding holding;

  HoldingItem({
    required this.key,
    required this.holding,
  });
}
