import '../model/stats.dart';

final Stats trackerStats = Stats(
  bestStreak: 12,
  completionRate: 84,
  weekDays: [
    WeeklyDay(day: 'M', isCompleted: true),
    WeeklyDay(day: 'T', isCompleted: true),
    WeeklyDay(day: 'W', isMissed: true),
    WeeklyDay(day: 'T', isMissed: true),
    WeeklyDay(day: 'F', isCompleted: true),
    WeeklyDay(day: 'S', isCompleted: true),
    WeeklyDay(day: 'S', isFuture: true),
  ],
);
