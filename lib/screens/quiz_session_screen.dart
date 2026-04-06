import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/dummy_data.dart';
import '../providers/quiz_session_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class QuizSessionScreen extends ConsumerWidget {
  const QuizSessionScreen({super.key, required this.examId});

  final String examId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exam = examById(examId);
    if (exam == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Exam')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Exam not found.', style: AppTextStyles.body(context)),
          ),
        ),
      );
    }

    final state = ref.watch(quizSessionProvider(examId));
    final notifier = ref.read(quizSessionProvider(examId).notifier);
    final total = kQuizQuestions.length;
    final q = state.currentQuestion;
    final progress = (state.questionIndex + 1) / total;

    void finishToResults() {
      final payload = notifier.buildResultPayload();
      context.goNamed('results', extra: payload);
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
        title: Text(
          exam.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkOnSurface.withValues(alpha: 0.08)
                            : AppColors.primaryNavy.withValues(alpha: 0.06),
                        color: AppColors.accentBlue,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Question ${state.questionIndex + 1} of $total',
                          style: AppTextStyles.caption(context),
                        ),
                        _TimerPill(seconds: state.secondsRemaining),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          q.text,
                          style: AppTextStyles.h2(context).copyWith(height: 1.35),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    for (var i = 0; i < q.options.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _AnswerTile(
                          label: String.fromCharCode(65 + i),
                          text: q.options[i],
                          index: i,
                          selected: state.selectedIndex == i,
                          reveal: state.revealAnswer,
                          correctIndex: q.correctIndex,
                          onTap: () => notifier.selectOption(i),
                        ),
                      ),
                    const SizedBox(height: 8),
                    FilledButton(
                      onPressed: !state.revealAnswer
                          ? null
                          : () {
                              if (state.isLastQuestion) {
                                finishToResults();
                              } else {
                                notifier.goToNextQuestion();
                              }
                            },
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      child: Text(
                        state.isLastQuestion ? 'View Results' : 'Next Question',
                        style: AppTextStyles.body(context).copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TimerPill extends StatelessWidget {
  const _TimerPill({required this.seconds});

  final int seconds;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final urgent = seconds <= 10;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: urgent
            ? AppColors.error.withValues(alpha: isDark ? 0.22 : 0.12)
            : AppColors.accentBlue.withValues(alpha: isDark ? 0.22 : 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: urgent
              ? AppColors.error.withValues(alpha: 0.45)
              : AppColors.accentBlue.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.timer_outlined,
            size: 18,
            color: urgent ? AppColors.error : AppColors.accentBlue,
          ),
          const SizedBox(width: 6),
          Text(
            '${seconds}s',
            style: AppTextStyles.caption(context).copyWith(
              color: urgent ? AppColors.error : AppColors.accentBlue,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    required this.label,
    required this.text,
    required this.index,
    required this.selected,
    required this.reveal,
    required this.correctIndex,
    required this.onTap,
  });

  final String label;
  final String text;
  final int index;
  final bool selected;
  final bool reveal;
  final int correctIndex;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCorrect = index == correctIndex;
    final showGreen = reveal && isCorrect;
    final showRed = reveal && selected && !isCorrect;

    Color borderColor = isDark
        ? AppColors.darkOnSurface.withValues(alpha: 0.12)
        : AppColors.primaryNavy.withValues(alpha: 0.12);

    if (selected && !reveal) {
      borderColor = AppColors.accentBlue;
    } else if (showGreen) {
      borderColor = AppColors.success;
    } else if (showRed) {
      borderColor = AppColors.error;
    }

    final bg = showGreen
        ? AppColors.success.withValues(alpha: isDark ? 0.18 : 0.08)
        : showRed
            ? AppColors.error.withValues(alpha: isDark ? 0.18 : 0.08)
            : selected && !reveal
                ? AppColors.accentBlue.withValues(alpha: isDark ? 0.18 : 0.1)
                : isDark
                    ? AppColors.darkCard
                    : Colors.white;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1, end: reveal && (showGreen || showRed) ? 1.02 : 1),
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeInOut,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: reveal ? null : onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.accentBlue.withValues(alpha: 0.15),
                  child: Text(
                    label,
                    style: AppTextStyles.caption(context).copyWith(
                      color: AppColors.accentBlue,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: AppTextStyles.body(context),
                  ),
                ),
                if (reveal && isCorrect)
                  const Icon(Icons.check_circle_rounded, color: AppColors.success),
                if (showRed) const Icon(Icons.cancel_rounded, color: AppColors.error),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
