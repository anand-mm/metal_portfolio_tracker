import 'package:flutter/material.dart';

class PercentageTile extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const PercentageTile({
    super.key,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 14, color: color)),
        const SizedBox(height: 4),
        Text(
          '${value.toStringAsFixed(1)}%',
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
