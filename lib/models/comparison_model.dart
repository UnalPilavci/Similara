class ComparisonResult {
  final int distance;
  final double similarityPercentage;
  final List<List<int>> matrix;
  final List<DiffSegment> segments;

  ComparisonResult({
    required this.distance,
    required this.similarityPercentage,
    required this.matrix,
    required this.segments,
  });
}

class DiffSegment {
  final String text;
  final DiffType type;

  DiffSegment(this.text, this.type);
}

enum DiffType { match, addition, deletion }