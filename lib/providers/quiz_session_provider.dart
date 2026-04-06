import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dummy_data.dart';
import '../models/exam.dart';
import '../models/question.dart';
import '../models/result.dart';

class QuizSessionState {
  const QuizSessionState({
    required this.exam,
    required this.questionIndex,
    required this.selectedIndex,
    required this.revealAnswer,
    required this.secondsRemaining,
    required this.answers,
    required this.sessionStart,
  });

  final Exam exam;
  final int questionIndex;
  final int? selectedIndex;
  final bool revealAnswer;
  final int secondsRemaining;
  final List<int?> answers;
  final DateTime sessionStart;

  Question get currentQuestion => kQuizQuestions[questionIndex];
  bool get isLastQuestion => questionIndex >= kQuizQuestions.length - 1;

  QuizSessionState copyWith({
    int? questionIndex,
    int? selectedIndex,
    bool clearSelected = false,
    bool? revealAnswer,
    int? secondsRemaining,
    List<int?>? answers,
  }) {
    return QuizSessionState(
      exam: exam,
      questionIndex: questionIndex ?? this.questionIndex,
      selectedIndex: clearSelected ? null : (selectedIndex ?? this.selectedIndex),
      revealAnswer: revealAnswer ?? this.revealAnswer,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      answers: answers ?? this.answers,
      sessionStart: sessionStart,
    );
  }
}

QuizSessionState _initialState(String examId) {
  final exam = examById(examId);
  if (exam == null) {
    throw StateError('Unknown exam id: $examId');
  }
  return QuizSessionState(
    exam: exam,
    questionIndex: 0,
    selectedIndex: null,
    revealAnswer: false,
    secondsRemaining: 30,
    answers: List<int?>.filled(kQuizQuestions.length, null),
    sessionStart: DateTime.now(),
  );
}

class QuizSessionNotifier extends StateNotifier<QuizSessionState> {
  QuizSessionNotifier(String examId) : super(_initialState(examId)) {
    _startTimer();
  }

  Timer? _timer;

  void _cancelTimer() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void dispose() {
    _cancelTimer();
    super.dispose();
  }

  void _startTimer() {
    _cancelTimer();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final s = state;
      if (s.revealAnswer) {
        return;
      }
      if (s.secondsRemaining <= 0) {
        return;
      }
      final next = s.secondsRemaining - 1;
      if (next <= 0) {
        state = s.copyWith(secondsRemaining: 0, revealAnswer: true);
        return;
      }
      state = s.copyWith(secondsRemaining: next);
    });
  }

  void selectOption(int index) {
    final s = state;
    if (s.revealAnswer) {
      return;
    }
    state = s.copyWith(selectedIndex: index, revealAnswer: true);
  }

  void goToNextQuestion() {
    final s = state;
    if (!s.revealAnswer || s.isLastQuestion) {
      return;
    }
    final chosen = s.selectedIndex;
    final nextAnswers = List<int?>.from(s.answers);
    nextAnswers[s.questionIndex] = chosen;

    state = QuizSessionState(
      exam: s.exam,
      questionIndex: s.questionIndex + 1,
      selectedIndex: null,
      revealAnswer: false,
      secondsRemaining: 30,
      answers: nextAnswers,
      sessionStart: s.sessionStart,
    );
    _startTimer();
  }

  QuizResult buildResultPayload() {
    final s = state;
    final merged = List<int?>.from(s.answers);
    if (s.questionIndex < merged.length) {
      merged[s.questionIndex] = s.selectedIndex;
    }

    final reviews = <QuestionReview>[];
    var correct = 0;
    var wrong = 0;
    for (var i = 0; i < kQuizQuestions.length; i++) {
      final q = kQuizQuestions[i];
      final sel = merged[i];
      final ok = sel != null && sel == q.correctIndex;
      if (ok) {
        correct++;
      } else {
        wrong++;
      }
      reviews.add(QuestionReview(question: q, selectedIndex: sel, wasCorrect: ok));
    }
    final elapsed = DateTime.now().difference(s.sessionStart).inSeconds;
    return QuizResult(
      exam: s.exam,
      correctCount: correct,
      wrongCount: wrong,
      totalQuestions: kQuizQuestions.length,
      timeTakenSeconds: elapsed < 1 ? 1 : elapsed,
      reviews: reviews,
    );
  }
}

final quizSessionProvider =
    StateNotifierProvider.autoDispose.family<QuizSessionNotifier, QuizSessionState, String>(
  (ref, examId) => QuizSessionNotifier(examId),
);
