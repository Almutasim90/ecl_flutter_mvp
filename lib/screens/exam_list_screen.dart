import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/dummy_data.dart';
import '../models/exam_category.dart';
import '../providers/exam_filter_provider.dart';
import '../theme/app_text_styles.dart';
import '../widgets/exam_tile_card.dart';

class ExamListScreen extends ConsumerWidget {
  const ExamListScreen({super.key});

  static const _filters = <({String label, ExamCategory? category})>[
    (label: 'All', category: null),
    (label: 'Reading', category: ExamCategory.reading),
    (label: 'Listening', category: ExamCategory.listening),
    (label: 'Grammar', category: ExamCategory.grammar),
    (label: 'Vocabulary', category: ExamCategory.vocabulary),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(examFilterProvider);
    final exams = kAllExams
        .where((e) => filter == null || e.category == filter)
        .toList(growable: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Exams'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            'Choose a module to practice. Progress saves locally in this demo.',
            style: AppTextStyles.body(context).copyWith(
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.72),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final f in _filters) ...[
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(f.label),
                      selected: filter == f.category,
                      onSelected: (_) {
                        ref.read(examFilterProvider.notifier).state = f.category;
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final e in exams) ...[
            ExamTileCard(
              exam: e,
              onTap: () => context.push('/quiz/${e.id}'),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
