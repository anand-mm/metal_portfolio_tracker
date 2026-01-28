import 'package:flutter/material.dart';
import '../../domain/entities/holding.dart';
import '../pages/add_holding_page.dart';

class HoldingListItem extends StatelessWidget {
  final Holding holding;
  final double ltp;
  final dynamic holdingKey; // Hive key for this holding

  const HoldingListItem({
    super.key,
    required this.holding,
    required this.ltp,
    required this.holdingKey,
  });

  @override
  Widget build(BuildContext context) {
    final value = holding.quantity * ltp;

    return ListTile(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AddHoldingPage(
              existingHolding: holding,
              holdingKey: holdingKey, // pass key
            ),
          ),
        );
      },
      title: Text(holding.name),
      subtitle: Text('Qty: ${holding.quantity} | Avg: ₹${holding.avgPrice}'),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('₹${value.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('LTP: ₹$ltp', style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}
