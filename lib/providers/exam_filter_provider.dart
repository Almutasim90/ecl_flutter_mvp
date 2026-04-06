import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/exam_category.dart';

/// `null` means "All".
final examFilterProvider = StateProvider<ExamCategory?>((ref) => null);
