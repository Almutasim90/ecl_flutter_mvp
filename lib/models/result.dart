import 'exam.dart';
import 'question.dart';

class QuestionReview {
  const QuestionReview({
    required this.question,
    required this.selectedIndex,
    required this.wasCorrect,
  });

  final Question question;
  final int? selectedIndex;
  final bool wasCorrect;
}

class QuizResult {
  const QuizResult({
    required this.exam,
    required this.correctCount,
    required this.wrongCount,
    required this.totalQuestions,
    required this.timeTakenSeconds,
    required this.reviews,
  });

  final Exam exam;
  final int correctCount;
  final int wrongCount;
  final int totalQuestions;
  final int timeTakenSeconds;
  final List<QuestionReview> reviews;
}
