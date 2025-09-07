class Farm {
  final String id;
  final String name;
  final String location;
  final String type;
  final double compliance;
  final String riskScore;
  final int pendingTasks;
  final List<Task> tasks;

  Farm({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.compliance,
    required this.riskScore,
    required this.pendingTasks,
    required this.tasks,
  });
}

class Task {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final DateTime dueDate;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.dueDate,
  });

  Task copyWith({bool? isCompleted}) {
    return Task(
      id: id,
      title: title,
      description: description,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate,
    );
  }
}

class User {
  final String id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });
}