import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../models/exam_category.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'difficulty_badge.dart';

class ExamTileCard extends StatelessWidget {
  const ExamTileCard({
    super.key,
    required this.exam,
    required this.onTap,
    this.showProgress = true,
  });

  final Exam exam;
  final VoidCallback onTap;
  final bool showProgress;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      exam.title,
                      style: AppTextStyles.h2(context),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  DifficultyBadge(difficulty: exam.difficulty),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _ChipPill(
                    label: exam.category.label,
                    isDark: isDark,
                  ),
                  _ChipPill(
                    label: '${exam.questionCount} Qs',
                    isDark: isDark,
                  ),
                  _ChipPill(
                    label: '${exam.estimatedMinutes} min',
                    isDark: isDark,
                  ),
                ],
              ),
              if (showProgress && exam.completionPercent > 0) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: exam.completionPercent / 100,
                    minHeight: 6,
                    backgroundColor: isDark
                        ? AppColors.darkOnSurface.withValues(alpha: 0.08)
                        : AppColors.primaryNavy.withValues(alpha: 0.06),
                    color: AppColors.accentBlue,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${exam.completionPercent.toStringAsFixed(0)}% complete',
                  style: AppTextStyles.caption(context),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ChipPill extends StatelessWidget {
  const _ChipPill({required this.label, required this.isDark});

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkOnSurface.withValues(alpha: 0.06)
            : AppColors.primaryNavy.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppTextStyles.caption(context).copyWith(
          color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
