import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/comparison_model.dart';

class DiffViewer extends StatelessWidget {
  final List<DiffSegment> segments;

  const DiffViewer({super.key, required this.segments});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
      ),
      child: segments.isEmpty
          ? const Text("Karşılaştırılacak veri yok", style: TextStyle(color: Colors.grey))
          : RichText(
        text: TextSpan(
          style: GoogleFonts.robotoMono(
            fontSize: 16,
            height: 1.5,
            color: Colors.white,
          ),
          children: segments.map((segment) {
            return TextSpan(
              text: segment.text,
              style: _getStyleForType(segment.type),
            );
          }).toList(),
        ),
      ),
    );
  }
  TextStyle _getStyleForType(DiffType type) {
    switch (type) {
      case DiffType.match:
        return const TextStyle(color: Colors.white);
      case DiffType.addition:
        return TextStyle(
          color: Colors.greenAccent,
          backgroundColor: Colors.greenAccent.withValues(alpha: 0.2),
          fontWeight: FontWeight.bold,
        );
      case DiffType.deletion:
        return TextStyle(
          color: Colors.redAccent,
          backgroundColor: Colors.redAccent.withValues(alpha: 0.2),
          decoration: TextDecoration.lineThrough,
          fontWeight: FontWeight.w300,
        );
    }
  }
}