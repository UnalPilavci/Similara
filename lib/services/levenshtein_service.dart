import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/comparison_model.dart';

class LevenshteinService {
  static Future<ComparisonResult> performCalculation(
      String s1, String s2, bool isWordMode) async {
    return await compute(calculate, {
      's1': s1,
      's2': s2,
      'isWordMode': isWordMode,
    });
  }

  static ComparisonResult calculate(Map<String, dynamic> inputs) {
    final String s1Raw = inputs['s1'] ?? "";
    final String s2Raw = inputs['s2'] ?? "";
    final bool isWordMode = inputs['isWordMode'] ?? false;

    final List<dynamic> l1 = isWordMode
        ? s1Raw.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList()
        : s1Raw.runes.toList();
    final List<dynamic> l2 = isWordMode
        ? s2Raw.split(RegExp(r'\s+')).where((e) => e.isNotEmpty).toList()
        : s2Raw.runes.toList();

    final int n = l1.length;
    final int m = l2.length;
    final List<List<int>> matrix = List.generate(n + 1, (_) => List.filled(m + 1, 0));
    for (int i = 0; i <= n; i++) {
      matrix[i][0] = i;
    }
    for (int j = 0; j <= m; j++) {
      matrix[0][j] = j;
    }

    for (int i = 1; i <= n; i++) {
      for (int j = 1; j <= m; j++) {
        final int cost = (l1[i - 1] == l2[j - 1]) ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost
        ].reduce(min);
      }
    }

    final int distance = matrix[n][m];
    final int maxLen = max(n, m);
    final double percentage = maxLen == 0 ? 100.0 : (1 - distance / maxLen) * 100;

    return ComparisonResult(
      distance: distance,
      similarityPercentage: percentage,
      matrix: matrix,
      segments: _generateSegments(l1, l2, matrix, isWordMode),
    );
  }

  static List<DiffSegment> _generateSegments(
      List<dynamic> l1, List<dynamic> l2, List<List<int>> matrix, bool isWordMode) {
    List<DiffSegment> segments = [];
    int i = l1.length;
    int j = l2.length;

    while (i > 0 || j > 0) {
      if (i > 0 && j > 0 && l1[i - 1] == l2[j - 1]) {
        String text = isWordMode ? "${l1[i - 1]} " : String.fromCharCode(l1[i - 1] as int);
        segments.add(DiffSegment(text, DiffType.match));
        i--;
        j--;
      } else if (j > 0 && (i == 0 || matrix[i][j - 1] <= matrix[i - 1][j])) {
        String text = isWordMode ? "${l2[j - 1]} " : String.fromCharCode(l2[j - 1] as int);
        segments.add(DiffSegment(text, DiffType.addition));
        j--;
      } else if (i > 0 && (j == 0 || matrix[i - 1][j] < matrix[i][j - 1])) {
        String text = isWordMode ? "${l1[i - 1]} " : String.fromCharCode(l1[i - 1] as int);
        segments.add(DiffSegment(text, DiffType.deletion));
        i--;
      }
    }
    return segments.reversed.toList();
  }
}