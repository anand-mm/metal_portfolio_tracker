import 'package:flutter/material.dart';
import '../bloc/portfolio_state.dart';
import 'percentage_tile.dart';

class PortfolioSummaryCard extends StatelessWidget {
  final PortfolioState state;

  const PortfolioSummaryCard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Total Portfolio Value',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 6),
            Text(
              '₹ ${state.totalValue.toStringAsFixed(2)}',
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                PercentageTile(
                  label: 'Gold',
                  value: state.goldPercentage,
                  color: Colors.amber,
                ),
                PercentageTile(
                  label: 'Silver',
                  value: state.silverPercentage,
                  color: Colors.grey,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
