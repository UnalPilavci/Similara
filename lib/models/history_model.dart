import 'package:hive/hive.dart';
part 'history_model.g.dart';

@HiveType(typeId: 0)
class ComparisonHistory extends HiveObject {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String sourceText;

  @HiveField(2)
  final String targetText;

  @HiveField(3)
  final double similarity;

  @HiveField(4)
  final DateTime dateTime;

  ComparisonHistory({
    required this.title,
    required this.sourceText,
    required this.targetText,
    required this.similarity,
    required this.dateTime,
  });
}