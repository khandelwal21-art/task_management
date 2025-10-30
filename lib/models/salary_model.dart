class Salary {
  String id;
  String sourceName;
  double amount;
  SalaryFrequency frequency;
  DateTime receivedDate;

  Salary({
    required this.id,
    required this.sourceName,
    required this.amount,
    required this.frequency,
    required this.receivedDate,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'sourceName': sourceName,
    'amount': amount,
    'frequency': frequency.name,
    'receivedDate': receivedDate.toIso8601String(),
  };

  factory Salary.fromJson(Map<String, dynamic> json) => Salary(
    id: json['id'],
    sourceName: json['sourceName'],
    amount: json['amount'].toDouble(),
    frequency: SalaryFrequency.values.firstWhere((e) => e.name == json['frequency']),
    receivedDate: DateTime.parse(json['receivedDate']),
  );
}

enum SalaryFrequency { weekly, monthly, yearly }
