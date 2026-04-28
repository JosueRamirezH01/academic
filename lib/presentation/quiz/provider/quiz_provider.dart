// ============================================================
// quiz_provider.dart
// Copia a:
// lib/presentation/quiz/provider/quiz_provider.dart
// ============================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/course/quiz.dart';
import '../../../domain/entities/course/question.dart';

// ── State ─────────────────────────────────────────────────────────────────────

class QuizState {
  final int currentIndex;
  final int? selectedOptionId;
  final Map<int, int> answers; // questionId → optionId elegido
  final bool isFinished;

  const QuizState({
    this.currentIndex = 0,
    this.selectedOptionId,
    this.answers = const {},
    this.isFinished = false,
  });

  // Porcentaje: respuestas contestadas / total * 100
  // Cuando tu API mande correct_option_id, cambia aquí el cálculo de correctas
  double scorePercent(int total) =>
      total == 0 ? 0 : (answers.length / total) * 100;

  // Cuántas contestó (sustituir por correctas cuando API lo soporte)
  int correctCount(int total) => answers.length;

  QuizState copyWith({
    int? currentIndex,
    int? selectedOptionId,
    bool clearSelected = false,
    Map<int, int>? answers,
    bool? isFinished,
  }) {
    return QuizState(
      currentIndex: currentIndex ?? this.currentIndex,
      selectedOptionId:
      clearSelected ? null : (selectedOptionId ?? this.selectedOptionId),
      answers: answers ?? this.answers,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}

// ── Notifier ──────────────────────────────────────────────────────────────────

class QuizNotifier extends StateNotifier<QuizState> {
  final Quiz _quiz;

  QuizNotifier(this._quiz) : super(const QuizState());

  Question get _currentQuestion => _quiz.questions[state.currentIndex];

  void selectOption(int optionId) =>
      state = state.copyWith(selectedOptionId: optionId);

  void nextQuestion() {
    if (state.selectedOptionId == null) return;
    final updated = {
      ...state.answers,
      _currentQuestion.id: state.selectedOptionId!,
    };
    state = state.copyWith(
      currentIndex: state.currentIndex + 1,
      answers: updated,
      clearSelected: true,
    );
  }

  void finish() {
    if (state.selectedOptionId == null) return;
    final updated = {
      ...state.answers,
      _currentQuestion.id: state.selectedOptionId!,
    };
    state = state.copyWith(answers: updated, isFinished: true);
  }

  void restart() => state = const QuizState();
}

// ── Provider ──────────────────────────────────────────────────────────────────

final quizProvider =
StateNotifierProvider.family<QuizNotifier, QuizState, Quiz>(
      (ref, quiz) => QuizNotifier(quiz),
);