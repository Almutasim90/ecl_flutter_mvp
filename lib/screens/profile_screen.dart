import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dummy_data.dart';
import '../models/user_profile.dart';
import '../providers/theme_mode_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = kDummyUser;
    final mode = ref.watch(themeModeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings are coming soon.')),
              );
            },
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _ProfileHeader(user: user),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(
                mode == ThemeMode.dark
                    ? Icons.dark_mode_outlined
                    : mode == ThemeMode.light
                        ? Icons.light_mode_outlined
                        : Icons.brightness_auto_rounded,
                color: AppColors.accentBlue,
              ),
              title: Text('Appearance', style: AppTextStyles.body(context)),
              subtitle: Text(
                switch (mode) {
                  ThemeMode.system => 'System default',
                  ThemeMode.dark => 'Dark',
                  ThemeMode.light => 'Light',
                },
                style: AppTextStyles.caption(context),
              ),
              trailing: DropdownButton<ThemeMode>(
                value: mode,
                underline: const SizedBox.shrink(),
                items: const [
                  DropdownMenuItem(value: ThemeMode.system, child: Text('System')),
                  DropdownMenuItem(value: ThemeMode.light, child: Text('Light')),
                  DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    ref.read(themeModeProvider.notifier).state = value;
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                SizedBox(
                  width: 124,
                  child: _StatCard(title: 'Total Exams', value: '${user.totalExams}'),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 124,
                  child: _StatCard(title: 'Avg Score', value: '${user.avgScorePercent}%'),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 124,
                  child: _StatCard(title: 'Best Streak', value: '${user.bestStreakDays} d'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text('Achievements', style: AppTextStyles.h2(context)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.92,
            ),
            itemCount: kAchievementBadges.length,
            itemBuilder: (context, i) {
              final b = kAchievementBadges[i];
              return _BadgeTile(badge: b);
            },
          ),
          const SizedBox(height: 24),
          Text('Recent activity', style: AppTextStyles.h2(context)),
          const SizedBox(height: 12),
          for (final a in kRecentActivity) _ActivityRow(item: a),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.user});

  final UserProfile user;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.accentBlue.withValues(alpha: 0.2),
              child: Text(
                user.initials,
                style: AppTextStyles.h1(context).copyWith(
                  color: AppColors.accentBlue,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user.fullName, style: AppTextStyles.h1(context)),
                  const SizedBox(height: 6),
                  Text(user.rank, style: AppTextStyles.body(context)),
                  const SizedBox(height: 4),
                  Text(
                    user.unit,
                    style: AppTextStyles.caption(context).copyWith(
                      color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        child: Column(
          children: [
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.h2(context),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({required this.badge});

  final AchievementBadge badge;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final locked = !badge.unlocked;
    final fg = locked
        ? (isDark ? AppColors.darkMuted : AppColors.lightMuted)
        : AppColors.accentBlue;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(badge.icon, size: 32, color: fg.withValues(alpha: locked ? 0.45 : 1)),
                if (locked)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Icon(Icons.lock_outline_rounded, size: 18, color: fg),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              badge.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption(context).copyWith(
                fontWeight: FontWeight.w700,
                color: locked ? fg : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.accentBlue.withValues(alpha: 0.12),
          child: Icon(item.icon, color: AppColors.accentBlue),
        ),
        title: Text(item.title, style: AppTextStyles.body(context)),
        subtitle: Text(
          item.subtitle,
          style: AppTextStyles.caption(context),
        ),
        trailing: Text(
          item.timestampLabel,
          style: AppTextStyles.caption(context).copyWith(
            color: isDark ? AppColors.darkMuted : AppColors.lightMuted,
          ),
        ),
      ),
    );
  }
}
