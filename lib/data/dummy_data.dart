import 'package:flutter/material.dart';

import '../models/difficulty.dart';
import '../models/exam.dart';
import '../models/exam_category.dart';
import '../models/question.dart';
import '../models/user_profile.dart';

/// Ahmed Al-Harthy profile — fixed dummy values per spec.
const UserProfile kDummyUser = UserProfile(
  fullName: 'Ahmed Al-Harthy',
  initials: 'AH',
  rank: 'Staff Sergeant',
  unit: 'Royal Air Force of Oman',
  streakDays: 12,
  totalExams: 24,
  avgScorePercent: 76,
  bestStreakDays: 18,
  todayScorePercent: 78,
);

/// Mon–Sun weekly scores (%).
const List<double> kWeeklyScores = [65, 70, 68, 80, 75, 82, 78];

const List<String> kWeekdayLabels = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

/// Eight exams — first five per spec; three additional for list depth.
const List<Exam> kAllExams = [
  Exam(
    id: 'reading_comp',
    title: 'Reading Comprehension',
    category: ExamCategory.reading,
    difficulty: Difficulty.medium,
    questionCount: 20,
    estimatedMinutes: 25,
    completionPercent: 60,
  ),
  Exam(
    id: 'grammar_fund',
    title: 'Grammar Fundamentals',
    category: ExamCategory.grammar,
    difficulty: Difficulty.easy,
    questionCount: 15,
    estimatedMinutes: 20,
    completionPercent: 0,
  ),
  Exam(
    id: 'vocab_build',
    title: 'Vocabulary Builder',
    category: ExamCategory.vocabulary,
    difficulty: Difficulty.hard,
    questionCount: 25,
    estimatedMinutes: 30,
    completionPercent: 35,
  ),
  Exam(
    id: 'listening',
    title: 'Listening Skills',
    category: ExamCategory.listening,
    difficulty: Difficulty.medium,
    questionCount: 18,
    estimatedMinutes: 22,
    completionPercent: 0,
  ),
  Exam(
    id: 'writing_ess',
    title: 'Writing Essentials',
    category: ExamCategory.writing,
    difficulty: Difficulty.hard,
    questionCount: 20,
    estimatedMinutes: 35,
    completionPercent: 10,
  ),
  Exam(
    id: 'military_terms',
    title: 'Military Terminology',
    category: ExamCategory.vocabulary,
    difficulty: Difficulty.medium,
    questionCount: 16,
    estimatedMinutes: 18,
    completionPercent: 0,
  ),
  Exam(
    id: 'report_writing',
    title: 'Operational Report Writing',
    category: ExamCategory.writing,
    difficulty: Difficulty.hard,
    questionCount: 12,
    estimatedMinutes: 28,
    completionPercent: 0,
  ),
  Exam(
    id: 'synonym',
    title: 'Synonym Challenge',
    category: ExamCategory.vocabulary,
    difficulty: Difficulty.easy,
    questionCount: 22,
    estimatedMinutes: 15,
    completionPercent: 50,
  ),
];

/// Shared 5-question bank for any quiz session (MVP).
const List<Question> kQuizQuestions = [
  Question(
    id: 'q1',
    text:
        'Choose the best synonym for "diligent" in a professional military context.',
    options: ['Lazy', 'Careful and hardworking', 'Angry', 'Temporary'],
    correctIndex: 1,
  ),
  Question(
    id: 'q2',
    text: 'Which sentence uses the present perfect correctly?',
    options: [
      'I have completed the briefing yesterday.',
      'I have completed the briefing.',
      'I completing the briefing.',
      'I will completed the briefing.',
    ],
    correctIndex: 1,
  ),
  Question(
    id: 'q3',
    text:
        'In the phrase "stand down", what does "down" most likely imply?',
    options: [
      'Move to a lower rank',
      'Cease active posture / relax from alert',
      'Sit on the floor',
      'Reduce volume',
    ],
    correctIndex: 1,
  ),
  Question(
    id: 'q4',
    text: 'Select the word that best completes: "The squadron remained ___ under pressure."',
    options: ['complacent', 'composed', 'obsolete', 'verbose'],
    correctIndex: 1,
  ),
  Question(
    id: 'q5',
    text:
        'Which option is the most formal closing for an official memorandum?',
    options: [
      'Cheers,',
      'Thanks!!',
      'Respectfully submitted,',
      'TTYL',
    ],
    correctIndex: 2,
  ),
];

const List<AchievementBadge> kAchievementBadges = [
  AchievementBadge(
    id: 'b1',
    title: 'First Steps',
    description: 'Complete your first exam',
    icon: Icons.flag_outlined,
    unlocked: true,
  ),
  AchievementBadge(
    id: 'b2',
    title: 'Week Warrior',
    description: '7-day study streak',
    icon: Icons.local_fire_department_outlined,
    unlocked: true,
  ),
  AchievementBadge(
    id: 'b3',
    title: 'Sharp Reader',
    description: 'Score 90%+ on Reading',
    icon: Icons.menu_book_outlined,
    unlocked: true,
  ),
  AchievementBadge(
    id: 'b4',
    title: 'Elite Listener',
    description: 'Perfect listening set',
    icon: Icons.headphones_outlined,
    unlocked: false,
  ),
  AchievementBadge(
    id: 'b5',
    title: 'Grammar Guard',
    description: '20 grammar sessions',
    icon: Icons.spellcheck_outlined,
    unlocked: false,
  ),
  AchievementBadge(
    id: 'b6',
    title: 'ECL Ace',
    description: 'Top score across all modules',
    icon: Icons.military_tech_outlined,
    unlocked: false,
  ),
];

const List<ActivityItem> kRecentActivity = [
  ActivityItem(
    title: 'Reading Comprehension',
    subtitle: 'Score 82% · Medium',
    timestampLabel: 'Today · 08:15',
    icon: Icons.menu_book_outlined,
  ),
  ActivityItem(
    title: 'Grammar Fundamentals',
    subtitle: 'Completed warm-up',
    timestampLabel: 'Yesterday',
    icon: Icons.edit_note_outlined,
  ),
  ActivityItem(
    title: 'Vocabulary Builder',
    subtitle: 'Progress saved · 35%',
    timestampLabel: '2 days ago',
    icon: Icons.translate_outlined,
  ),
  ActivityItem(
    title: 'Listening Skills',
    subtitle: 'Practice set 3',
    timestampLabel: '3 days ago',
    icon: Icons.hearing_outlined,
  ),
  ActivityItem(
    title: 'Writing Essentials',
    subtitle: 'Outline draft reviewed',
    timestampLabel: '5 days ago',
    icon: Icons.draw_outlined,
  ),
];

Exam? examById(String id) {
  for (final e in kAllExams) {
    if (e.id == id) {
      return e;
    }
  }
  return null;
}
