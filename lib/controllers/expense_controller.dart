import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/expense_model.dart';

class ExpenseController extends GetxController {
  final _storage = GetStorage();
  final RxList<Expense> expenses = <Expense>[].obs;
  final RxString selectedCategory = 'All'.obs;

  @override
  void onInit() {
    super.onInit();
    loadExpenses();
    loadDummyData();
  }

  void loadExpenses() {
    final expensesData = _storage.read('expenses');
    if (expensesData != null) {
      expenses.value = (expensesData as List)
          .map((expense) => Expense.fromJson(expense))
          .toList();
    }
  }

  void saveExpenses() {
    _storage.write('expenses', expenses.map((expense) => expense.toJson()).toList());
  }

  void addExpense(String category, double amount, String description, ExpenseType type) {
    final expense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      category: category,
      amount: amount,
      description: description,
      timestamp: DateTime.now(),
      type: type,
    );
    
    expenses.add(expense);
    saveExpenses();
  }

  void deleteExpense(String id) {
    expenses.removeWhere((expense) => expense.id == id);
    saveExpenses();
  }

  void updateExpense(String id, String category, double amount, String description) {
    final index = expenses.indexWhere((expense) => expense.id == id);
    if (index != -1) {
      expenses[index].category = category;
      expenses[index].amount = amount;
      expenses[index].description = description;
      saveExpenses();
    }
  }

  List<Expense> getFilteredExpenses() {
    if (selectedCategory.value == 'All') {
      return expenses;
    }
    return expenses.where((expense) => expense.category == selectedCategory.value).toList();
  }

  double getTotalExpenses() {
    return expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  double getMonthlyTotal() {
    final now = DateTime.now();
    final monthlyExpenses = expenses.where((expense) =>
        expense.timestamp.year == now.year &&
        expense.timestamp.month == now.month);
    return monthlyExpenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  Map<String, double> getCategoryTotals() {
    final Map<String, double> categoryTotals = {};
    for (final expense in expenses) {
      categoryTotals[expense.category] = 
          (categoryTotals[expense.category] ?? 0) + expense.amount;
    }
    return categoryTotals;
  }

  List<String> getCategories() {
    return expenses.map((expense) => expense.category).toSet().toList();
  }

  void loadDummyData() {
    if (expenses.isEmpty) {
      final dummyExpenses = [
        Expense(
          id: '1',
          category: 'Food',
          amount: 25.50,
          description: 'Lunch at restaurant',
          timestamp: DateTime.now().subtract(Duration(days: 1)),
          type: ExpenseType.daily,
        ),
        Expense(
          id: '2',
          category: 'Transport',
          amount: 15.00,
          description: 'Taxi fare',
          timestamp: DateTime.now().subtract(Duration(hours: 3)),
          type: ExpenseType.daily,
        ),
        Expense(
          id: '3',
          category: 'Utilities',
          amount: 120.00,
          description: 'Electricity bill',
          timestamp: DateTime.now().subtract(Duration(days: 5)),
          type: ExpenseType.monthly,
        ),
        Expense(
          id: '4',
          category: 'Entertainment',
          amount: 45.00,
          description: 'Movie tickets',
          timestamp: DateTime.now().subtract(Duration(days: 2)),
          type: ExpenseType.daily,
        ),
      ];
      
      expenses.addAll(dummyExpenses);
      saveExpenses();
    }
  }
}
