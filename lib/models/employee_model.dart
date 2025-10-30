import 'expense_model.dart';

class Employee {
  String id;
  String name;
  String role;
  String department;
  DateTime startDate;
  double salary;
  List<Leave> leaves;
  List<Expense> expenses;

  Employee({
    required this.id,
    required this.name,
    required this.role,
    required this.department,
    required this.startDate,
    this.salary = 0.0,
    this.leaves = const [],
    this.expenses = const [],
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'role': role,
    'department': department,
    'startDate': startDate.toIso8601String(),
    'salary': salary,
    'leaves': leaves.map((e) => e.toJson()).toList(),
    'expenses': expenses.map((e) => e.toJson()).toList(),
  };

  factory Employee.fromJson(Map<String, dynamic> json) => Employee(
    id: json['id'],
    name: json['name'],
    role: json['role'],
    department: json['department'],
    startDate: DateTime.parse(json['startDate']),
    salary: json['salary']?.toDouble() ?? 0.0,
    leaves: (json['leaves'] as List?)?.map((e) => Leave.fromJson(e)).toList() ?? [],
    expenses: (json['expenses'] as List?)?.map((e) => Expense.fromJson(e)).toList() ?? [],
  );
}

class Leave {
  String id;
  LeaveType type;
  DateTime startDate;
  DateTime endDate;
  String reason;
  LeaveStatus status;

  Leave({
    required this.id,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.reason,
    this.status = LeaveStatus.pending,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'reason': reason,
    'status': status.name,
  };

  factory Leave.fromJson(Map<String, dynamic> json) => Leave(
    id: json['id'],
    type: LeaveType.values.firstWhere((e) => e.name == json['type']),
    startDate: DateTime.parse(json['startDate']),
    endDate: DateTime.parse(json['endDate']),
    reason: json['reason'],
    status: LeaveStatus.values.firstWhere((e) => e.name == json['status']),
  );
}

enum LeaveType { sick, casual, earned }
enum LeaveStatus { pending, approved, rejected }
