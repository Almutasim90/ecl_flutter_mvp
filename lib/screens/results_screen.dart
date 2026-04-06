import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

import '../models/result.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/animated_score_ring.dart';
import '../widgets/app_card.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.payload});

  final QuizResult payload;

  int _stars() {
    final p = payload.correctCount / payload.totalQuestions;
    if (p >= 0.9) {
      return 3;
    }
    if (p >= 0.6) {
      return 2;
    }
    return 1;
  }

  String _formatTime(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m == 0) {
      return '${s}s';
    }
    return '${m}m ${s.toString().padLeft(2, '0')}s';
  }

  @override
  Widget build(BuildContext context) {
    final fraction = payload.correctCount / payload.totalQuestions;
    final pct = (fraction * 100).round();
    final stars = _stars();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Results'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.go('/exams'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                payload.exam.title,
                style: AppTextStyles.h2(context),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 120,
                child: Lottie.asset(
                  'assets/lottie/pulse.json',
                  repeat: true,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                ),
              ),
              AnimatedScoreRing(
                fraction: fraction,
                centerLabel: '$pct%',
                subtitle: '',
              ),
              const SizedBox(height: 8),
              Text(
                'You scored ${payload.correctCount} out of ${payload.totalQuestions}',
                textAlign: TextAlign.center,
                style: AppTextStyles.h2(context).copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  final on = i < stars;
                  final isDark = Theme.of(context).brightness == Brightness.dark;
                  final dim = isDark ? AppColors.darkMuted : AppColors.lightMuted;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Icon(
                      Icons.star_rounded,
                      size: 36,
                      color: on ? AppColors.warning : dim.withValues(alpha: 0.35),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    SizedBox(
                      width: 118,
                      child: _StatPill(
                        label: 'Correct',
                        value: '${payload.correctCount}',
                        color: AppColors.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 118,
                      child: _StatPill(
                        label: 'Wrong',
                        value: '${payload.wrongCount}',
                        color: AppColors.error,
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 118,
                      child: _StatPill(
                        label: 'Time',
                        value: _formatTime(payload.timeTakenSeconds),
                        color: AppColors.accentBlue,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text('Question review', style: AppTextStyles.h2(context)),
              const SizedBox(height: 12),
              for (final r in payload.reviews)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: AppCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.question.text, style: AppTextStyles.body(context)),
                        const SizedBox(height: 10),
                        Text(
                          'Correct: ${r.question.options[r.question.correctIndex]}',
                          style: AppTextStyles.caption(context).copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (r.selectedIndex != null && !r.wasCorrect) ...[
                          const SizedBox(height: 4),
                          Text(
                            'Your answer: ${r.question.options[r.selectedIndex!]}',
                            style: AppTextStyles.caption(context).copyWith(
                              color: AppColors.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => context.go('/quiz/${payload.exam.id}'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text('Try Again', style: AppTextStyles.body(context)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => context.go('/exams'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text('Back to Exams', style: AppTextStyles.body(context)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Column(
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.h2(context).copyWith(color: color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.caption(context).copyWith(
                color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
