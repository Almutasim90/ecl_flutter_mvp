import 'package:flutter/material.dart';

class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.initials,
    required this.rank,
    required this.unit,
    required this.streakDays,
    required this.totalExams,
    required this.avgScorePercent,
    required this.bestStreakDays,
    required this.todayScorePercent,
  });

  final String fullName;
  final String initials;
  final String rank;
  final String unit;
  final int streakDays;
  final int totalExams;
  final int avgScorePercent;
  final int bestStreakDays;
  final int todayScorePercent;
}

class ActivityItem {
  const ActivityItem({
    required this.title,
    required this.subtitle,
    required this.timestampLabel,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String timestampLabel;
  final IconData icon;
}

class AchievementBadge {
  const AchievementBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.unlocked,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final bool unlocked;
}
