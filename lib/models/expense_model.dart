class Expense {
  String id;
  String category;
  double amount;
  String description;
  DateTime timestamp;
  ExpenseType type;

  Expense({
    required this.id,
    required this.category,
    required this.amount,
    this.description = '',
    required this.timestamp,
    this.type = ExpenseType.daily,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category,
    'amount': amount,
    'description': description,
    'timestamp': timestamp.toIso8601String(),
    'type': type.name,
  };

  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    id: json['id'],
    category: json['category'],
    amount: json['amount'].toDouble(),
    description: json['description'] ?? '',
    timestamp: DateTime.parse(json['timestamp']),
    type: ExpenseType.values.firstWhere((e) => e.name == json['type']),
  );
}

enum ExpenseType { daily, monthly, yearly }
