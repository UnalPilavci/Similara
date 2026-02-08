import 'package:flutter/material.dart';

class SimilarityGauge extends StatelessWidget {
  final double percentage;

  const SimilarityGauge({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "%${percentage.toStringAsFixed(1)}",
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: _getColorForPercentage(percentage),
          ),
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: percentage / 100,
            minHeight: 12,
            backgroundColor: Colors.grey[800],
            valueColor: AlwaysStoppedAnimation<Color>(
              _getColorForPercentage(percentage),
            ),
          ),
        ),
      ],
    );
  }

  Color _getColorForPercentage(double p) {
    if (p > 80) return Colors.greenAccent;
    if (p > 50) return Colors.orangeAccent;
    return Colors.redAccent;
  }
}