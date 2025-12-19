class Stats {
  final int bestStreak;
  final int completionRate;
  final List<WeeklyDay> weekDays;

  Stats({
    required this.bestStreak,
    required this.completionRate,
    required this.weekDays,
  });
}

class WeeklyDay {
  final String day;
  final bool isCompleted;
  final bool isMissed;
  final bool isFuture;

  WeeklyDay({
    required this.day,
    this.isCompleted = false,
    this.isMissed = false,
    this.isFuture = false,
  });
}
