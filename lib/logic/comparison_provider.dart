import 'dart:async';
import 'package:flutter_riverpod/legacy.dart';
import '../models/comparison_model.dart';
import '../services/levenshtein_service.dart';

class ComparisonState {
  final ComparisonResult? result;
  final bool isLoading;
  final bool isWordMode;
  final String error;

  const ComparisonState({
    this.result,
    this.isLoading = false,
    this.isWordMode = false,
    this.error = "",
  });

  ComparisonState copyWith({
    ComparisonResult? result,
    bool? isLoading,
    bool? isWordMode,
    String? error,
  }) {
    return ComparisonState(
      result: result ?? this.result,
      isLoading: isLoading ?? this.isLoading,
      isWordMode: isWordMode ?? this.isWordMode,
      error: error ?? this.error,
    );
  }
}

final comparisonProvider = StateNotifierProvider<ComparisonNotifier, ComparisonState>((ref) {
  return ComparisonNotifier();
});

class ComparisonNotifier extends StateNotifier<ComparisonState> {
  ComparisonNotifier() : super(const ComparisonState());

  Timer? _debounce;

  void toggleMode(String s1, String s2) {
    state = state.copyWith(isWordMode: !state.isWordMode);
    onTextChanged(s1, s2);
  }

  void onTextChanged(String s1, String s2) {
    if (s1.isEmpty && s2.isEmpty) {
      _debounce?.cancel();
      state = state.copyWith(result: null, isLoading: false, error: "");
      return;
    }
    if (_debounce?.isActive ?? false) {
      _debounce!.cancel();
    }

    _debounce = Timer(const Duration(milliseconds: 600), () {
      _calculate(s1, s2);
    });
  }

  Future<void> _calculate(String s1, String s2) async {
    state = state.copyWith(isLoading: true, error: "");

    try {
      final result = await LevenshteinService.performCalculation(
        s1,
        s2,
        state.isWordMode,
      );

      state = state.copyWith(result: result, isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: "Hesaplama hatası: $e",
      );
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}