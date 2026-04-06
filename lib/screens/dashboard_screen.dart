import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/dummy_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/exam_tile_card.dart';
import '../widgets/metric_stat_card.dart';
import '../widgets/weekly_score_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = kDummyUser;
    final continueExam = kAllExams.firstWhere((e) => e.id == 'reading_comp');
    final recommended = kAllExams.where((e) => e.id == 'grammar_fund' || e.id == 'listening').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notifications are coming soon.')),
              );
            },
            icon: const Icon(Icons.notifications_none_rounded),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight - 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Welcome back, Ahmed',
                    style: AppTextStyles.display(context).copyWith(fontSize: 28),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Stay mission-ready with focused English practice.',
                    style: AppTextStyles.body(context).copyWith(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.darkMuted
                          : AppColors.lightMuted,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        MetricStatCard(
                          label: "Today's Score",
                          value: '${user.todayScorePercent}%',
                          icon: Icons.trending_up_rounded,
                        ),
                        const SizedBox(width: 12),
                        MetricStatCard(
                          label: 'Study Streak',
                          value: '${user.streakDays} days',
                          icon: Icons.local_fire_department_outlined,
                        ),
                        const SizedBox(width: 12),
                        MetricStatCard(
                          label: 'Exams Done',
                          value: '${user.totalExams}',
                          icon: Icons.fact_check_outlined,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Weekly performance', style: AppTextStyles.h2(context)),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Score trend (%)',
                            style: AppTextStyles.caption(context),
                          ),
                          const WeeklyScoreChart(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Continue where you left off', style: AppTextStyles.h2(context)),
                  const SizedBox(height: 12),
                  ExamTileCard(
                    exam: continueExam,
                    onTap: () => context.push('/quiz/${continueExam.id}'),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Recommended for you', style: AppTextStyles.h2(context)),
                      TextButton(
                        onPressed: () => context.go('/exams'),
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (final e in recommended) ...[
                    ExamTileCard(
                      exam: e,
                      onTap: () => context.push('/quiz/${e.id}'),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
