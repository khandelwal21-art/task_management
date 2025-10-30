import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/salary_model.dart';

class SalaryController extends GetxController {
  final _storage = GetStorage();
  final RxList<Salary> salaries = <Salary>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSalaries();
    loadDummyData();
  }

  void loadSalaries() {
    final salariesData = _storage.read('salaries');
    if (salariesData != null) {
      salaries.value = (salariesData as List)
          .map((salary) => Salary.fromJson(salary))
          .toList();
    }
  }

  void saveSalaries() {
    _storage.write('salaries', salaries.map((salary) => salary.toJson()).toList());
  }

  void addSalary(String sourceName, double amount, SalaryFrequency frequency) {
    final salary = Salary(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      sourceName: sourceName,
      amount: amount,
      frequency: frequency,
      receivedDate: DateTime.now(),
    );
    
    salaries.add(salary);
    saveSalaries();
  }

  void deleteSalary(String id) {
    salaries.removeWhere((salary) => salary.id == id);
    saveSalaries();
  }

  double getTotalIncome() {
    return salaries.fold(0.0, (sum, salary) => sum + salary.amount);
  }

  double getMonthlyIncome() {
    double total = 0.0;
    for (final salary in salaries) {
      switch (salary.frequency) {
        case SalaryFrequency.weekly:
          total += salary.amount * 4.33; // Average weeks per month
          break;
        case SalaryFrequency.monthly:
          total += salary.amount;
          break;
        case SalaryFrequency.yearly:
          total += salary.amount / 12;
          break;
      }
    }
    return total;
  }

  double getYearlyIncome() {
    double total = 0.0;
    for (final salary in salaries) {
      switch (salary.frequency) {
        case SalaryFrequency.weekly:
          total += salary.amount * 52; // Weeks per year
          break;
        case SalaryFrequency.monthly:
          total += salary.amount * 12;
          break;
        case SalaryFrequency.yearly:
          total += salary.amount;
          break;
      }
    }
    return total;
  }

  Map<SalaryFrequency, int> getFrequencyOverview() {
    final Map<SalaryFrequency, int> overview = {};
    for (final salary in salaries) {
      overview[salary.frequency] = (overview[salary.frequency] ?? 0) + 1;
    }
    return overview;
  }

  void loadDummyData() {
    if (salaries.isEmpty) {
      final dummySalaries = [
        Salary(
          id: '1',
          sourceName: 'Main Job - Software Developer',
          amount: 5000.00,
          frequency: SalaryFrequency.monthly,
          receivedDate: DateTime.now().subtract(Duration(days: 15)),
        ),
        Salary(
          id: '2',
          sourceName: 'Freelance Project',
          amount: 1200.00,
          frequency: SalaryFrequency.monthly,
          receivedDate: DateTime.now().subtract(Duration(days: 5)),
        ),
        Salary(
          id: '3',
          sourceName: 'Investment Returns',
          amount: 500.00,
          frequency: SalaryFrequency.monthly,
          receivedDate: DateTime.now().subtract(Duration(days: 10)),
        ),
      ];
      
      salaries.addAll(dummySalaries);
      saveSalaries();
    }
  }
}
