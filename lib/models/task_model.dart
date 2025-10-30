class Task {
  String id;
  String title;
  String description;
  TaskPriority priority;
  TaskStatus status;
  DateTime createdAt;
  DateTime? completedAt;
  String? comment;
  bool isInToday;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.priority = TaskPriority.medium,
    this.status = TaskStatus.pending,
    required this.createdAt,
    this.completedAt,
    this.comment,
    this.isInToday = false,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'priority': priority.name,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
    'completedAt': completedAt?.toIso8601String(),
    'comment': comment,
    'isInToday': isInToday,
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    description: json['description'] ?? '',
    priority: TaskPriority.values.firstWhere((e) => e.name == json['priority']),
    status: TaskStatus.values.firstWhere((e) => e.name == json['status']),
    createdAt: DateTime.parse(json['createdAt']),
    completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
    comment: json['comment'],
    isInToday: json['isInToday'] ?? false,
  );
}

enum TaskPriority { low, medium, high }
enum TaskStatus { pending, completed }
