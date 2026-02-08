import 'package:flutter_riverpod/legacy.dart';
import 'package:hive/hive.dart';
import '../models/history_model.dart';

final historyProvider = StateNotifierProvider<HistoryNotifier, List<ComparisonHistory>>((ref) {
  return HistoryNotifier();
});

class HistoryNotifier extends StateNotifier<List<ComparisonHistory>> {
  HistoryNotifier() : super([]) {
    _loadHistory();
  }

  final _box = Hive.box<ComparisonHistory>('history_box');

  void _loadHistory() {
    state = _box.values.toList().reversed.toList();
  }

  void addRecord({
    required String s1,
    required String s2,
    required double similarity,
  }) {
    final newRecord = ComparisonHistory(
      title: "Analiz ${state.length + 1}",
      sourceText: s1,
      targetText: s2,
      similarity: similarity,
      dateTime: DateTime.now(),
    );

    _box.add(newRecord);
    _loadHistory();
  }

  void deleteRecord(int index) {
    final actualIndex = _box.length - 1 - index;
    _box.deleteAt(actualIndex);
    _loadHistory();
  }
}