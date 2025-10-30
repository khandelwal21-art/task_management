import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../models/employee_model.dart';
import '../models/expense_model.dart';

class EmployeeController extends GetxController {
  final _storage = GetStorage();
  final RxList<Employee> employees = <Employee>[].obs;
  final RxList<Leave> allLeaves = <Leave>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadEmployees();
    loadDummyData();
  }

  void loadEmployees() {
    final employeesData = _storage.read('employees');
    if (employeesData != null) {
      employees.value = (employeesData as List)
          .map((employee) => Employee.fromJson(employee))
          .toList();
      
      // Extract all leaves
      allLeaves.clear();
      for (final employee in employees) {
        allLeaves.addAll(employee.leaves);
      }
    }
  }

  void saveEmployees() {
    _storage.write('employees', employees.map((employee) => employee.toJson()).toList());
  }

  void addEmployee(String name, String role, String department, double salary) {
    final employee = Employee(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      role: role,
      department: department,
      startDate: DateTime.now(),
      salary: salary,
    );
    
    employees.add(employee);
    saveEmployees();
  }

  void updateEmployee(String id, String name, String role, String department, double salary) {
    final index = employees.indexWhere((employee) => employee.id == id);
    if (index != -1) {
      employees[index].name = name;
      employees[index].role = role;
      employees[index].department = department;
      employees[index].salary = salary;
      saveEmployees();
    }
  }

  void deleteEmployee(String id) {
    employees.removeWhere((employee) => employee.id == id);
    saveEmployees();
  }

  void addLeave(String employeeId, LeaveType type, DateTime startDate, DateTime endDate, String reason) {
    final leave = Leave(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      startDate: startDate,
      endDate: endDate,
      reason: reason,
    );
    
    final employeeIndex = employees.indexWhere((emp) => emp.id == employeeId);
    if (employeeIndex != -1) {
      employees[employeeIndex].leaves.add(leave);
      allLeaves.add(leave);
      saveEmployees();
    }
  }

  void updateLeaveStatus(String leaveId, LeaveStatus status) {
    for (final employee in employees) {
      final leaveIndex = employee.leaves.indexWhere((leave) => leave.id == leaveId);
      if (leaveIndex != -1) {
        employee.leaves[leaveIndex].status = status;
        
        final allLeaveIndex = allLeaves.indexWhere((leave) => leave.id == leaveId);
        if (allLeaveIndex != -1) {
          allLeaves[allLeaveIndex].status = status;
        }
        
        saveEmployees();
        break;
      }
    }
  }

  void addEmployeeExpense(String employeeId, String category, double amount, String description) {
    final expense = Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      category: category,
      amount: amount,
      description: description,
      timestamp: DateTime.now(),
    );
    
    final employeeIndex = employees.indexWhere((emp) => emp.id == employeeId);
    if (employeeIndex != -1) {
      employees[employeeIndex].expenses.add(expense);
      saveEmployees();
    }
  }

  int getActiveLeaves() {
    final now = DateTime.now();
    return allLeaves.where((leave) =>
        leave.status == LeaveStatus.approved &&
        leave.startDate.isBefore(now) &&
        leave.endDate.isAfter(now)).length;
  }

  double getTotalSalaryExpense() {
    return employees.fold(0.0, (sum, employee) => sum + employee.salary);
  }

  Map<String, int> getDepartmentCounts() {
    final Map<String, int> counts = {};
    for (final employee in employees) {
      counts[employee.department] = (counts[employee.department] ?? 0) + 1;
    }
    return counts;
  }

  void loadDummyData() {
    if (employees.isEmpty) {
      final dummyEmployees = [
        Employee(
          id: '1',
          name: 'John Doe',
          role: 'Software Developer',
          department: 'Engineering',
          startDate: DateTime.now().subtract(Duration(days: 365)),
          salary: 5000.00,
          leaves: [
            Leave(
              id: 'l1',
              type: LeaveType.casual,
              startDate: DateTime.now().add(Duration(days: 5)),
              endDate: DateTime.now().add(Duration(days: 7)),
              reason: 'Personal work',
              status: LeaveStatus.approved,
            ),
          ],
        ),
        Employee(
          id: '2',
          name: 'Jane Smith',
          role: 'UI/UX Designer',
          department: 'Design',
          startDate: DateTime.now().subtract(Duration(days: 200)),
          salary: 4500.00,
        ),
        Employee(
          id: '3',
          name: 'Mike Johnson',
          role: 'Project Manager',
          department: 'Management',
          startDate: DateTime.now().subtract(Duration(days: 500)),
          salary: 6000.00,
          leaves: [
            Leave(
              id: 'l2',
              type: LeaveType.sick,
              startDate: DateTime.now().subtract(Duration(days: 2)),
              endDate: DateTime.now().add(Duration(days: 1)),
              reason: 'Flu',
              status: LeaveStatus.approved,
            ),
          ],
        ),
      ];
      
      employees.addAll(dummyEmployees);
      
      // Extract all leaves
      for (final employee in employees) {
        allLeaves.addAll(employee.leaves);
      }
      
      saveEmployees();
    }
  }
}
