class TodoState {
  final List<String> tasks;
  final String? lastDeleted;
  final int? lastDeletedIndex;

  const TodoState({
    required this.tasks,
    this.lastDeleted,
    this.lastDeletedIndex,
  });

  TodoState copyWith({
    List<String>? tasks,
    String? lastDeleted,
    int? lastDeletedIndex,
    bool clearLastDeleted = false,
  }) {
    return TodoState(
      tasks: tasks ?? this.tasks,
      lastDeleted: clearLastDeleted ? null : (lastDeleted ?? this.lastDeleted),
      lastDeletedIndex: clearLastDeleted
          ? null
          : (lastDeletedIndex ?? this.lastDeletedIndex),
    );
  }
}
