import 'difficulty.dart';
import 'exam_category.dart';

class Exam {
  const Exam({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.questionCount,
    required this.estimatedMinutes,
    required this.completionPercent,
  });

  final String id;
  final String title;
  final ExamCategory category;
  final Difficulty difficulty;
  final int questionCount;
  final int estimatedMinutes;
  final double completionPercent;
}
