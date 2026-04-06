enum ExamCategory {
  reading,
  listening,
  grammar,
  vocabulary,
  writing,
}

extension ExamCategoryX on ExamCategory {
  String get label {
    switch (this) {
      case ExamCategory.reading:
        return 'Reading';
      case ExamCategory.listening:
        return 'Listening';
      case ExamCategory.grammar:
        return 'Grammar';
      case ExamCategory.vocabulary:
        return 'Vocabulary';
      case ExamCategory.writing:
        return 'Writing';
    }
  }
}
