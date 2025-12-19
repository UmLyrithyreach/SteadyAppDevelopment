class Task {
  final String id;
  final String name;
  final String frequency;
  final int tokensCost;
  final bool isCompleted;
  final bool isInProgress;

  Task({
    required this.id,
    required this.name,
    required this.frequency,
    this.tokensCost = 1,
    this.isCompleted = false,
    this.isInProgress = false,
  });

  Task copyWith({
    String? id,
    String? name,
    String? frequency,
    int? tokensCost,
    bool? isCompleted,
    bool? isInProgress,
  }) {
    return Task(
      id: id ?? this.id,
      name: name ?? this.name,
      frequency: frequency ?? this.frequency,
      tokensCost: tokensCost ?? this.tokensCost,
      isCompleted: isCompleted ?? this.isCompleted,
      isInProgress: isInProgress ?? this.isInProgress,
    );
  }
}
