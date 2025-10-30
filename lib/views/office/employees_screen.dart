import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/employee_controller.dart';
import '../../models/employee_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../utils/app_colors.dart';
import 'package:intl/intl.dart';

class EmployeesScreen extends StatelessWidget {
  final employeeController = Get.find<EmployeeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Employees',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => _showAddEmployeeDialog(context),
          ),
        ],
      ),
      body: Obx(() {
        if (employeeController.employees.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_outline, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text(
                  'No employees found',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Add your first employee to get started',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: employeeController.employees.length,
          itemBuilder: (context, index) {
            final employee = employeeController.employees[index];
            return _buildEmployeeCard(employee, context);
          },
        );
      }),
    );
  }

  Widget _buildEmployeeCard(Employee employee, BuildContext context) {
    return GlassCard(
      margin: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Text(
                  employee.name.substring(0, 1).toUpperCase(),
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.name,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      employee.role,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuButton(
                icon: Icon(Icons.more_vert, color: Colors.grey[400]),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: Text('Edit'),
                    value: 'edit',
                  ),
                  PopupMenuItem(
                    child: Text('Delete'),
                    value: 'delete',
                  ),
                ],
                onSelected: (value) {
                  if (value == 'edit') {
                    _showEditEmployeeDialog(context, employee);
                  } else if (value == 'delete') {
                    _showDeleteConfirmation(context, employee);
                  }
                },
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              _buildInfoChip(Icons.domain, employee.department, AppColors.accent),
              SizedBox(width: 8),
              _buildInfoChip(
                Icons.attach_money, 
                '\$${employee.salary.toStringAsFixed(0)}', 
                AppColors.success,
              ),
            ],
          ),
          SizedBox(height: 8),
          Row(
            children: [
              _buildInfoChip(
                Icons.calendar_today, 
                'Started ${DateFormat('MMM yyyy').format(employee.startDate)}', 
                AppColors.primary,
              ),
              SizedBox(width: 8),
              _buildInfoChip(
                Icons.event_busy, 
                '${employee.leaves.length} leaves', 
                AppColors.warning,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddEmployeeDialog(BuildContext context) {
    final nameController = TextEditingController();
    final roleController = TextEditingController();
    final departmentController = TextEditingController();
    final salaryController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add Employee',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  label: 'Name',
                  controller: nameController,
                  validator: (value) => value?.isEmpty ?? true ? 'Name is required' : null,
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Role',
                  controller: roleController,
                  validator: (value) => value?.isEmpty ?? true ? 'Role is required' : null,
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Department',
                  controller: departmentController,
                  validator: (value) => value?.isEmpty ?? true ? 'Department is required' : null,
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Salary',
                  controller: salaryController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) return 'Salary is required';
                    if (double.tryParse(value!) == null) return 'Enter valid salary';
                    return null;
                  },
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'Cancel',
                        onPressed: () => Get.back(),
                        isOutlined: true,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        text: 'Add',
                        onPressed: () {
                          if (formKey.currentState?.validate() ?? false) {
                            employeeController.addEmployee(
                              nameController.text.trim(),
                              roleController.text.trim(),
                              departmentController.text.trim(),
                              double.parse(salaryController.text),
                            );
                            Get.back();
                            Get.snackbar(
                              'Success',
                              'Employee added successfully',
                              backgroundColor: AppColors.success,
                              colorText: Colors.white,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showEditEmployeeDialog(BuildContext context, Employee employee) {
    final nameController = TextEditingController(text: employee.name);
    final roleController = TextEditingController(text: employee.role);
    final departmentController = TextEditingController(text: employee.department);
    final salaryController = TextEditingController(text: employee.salary.toString());
    final formKey = GlobalKey<FormState>();

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: EdgeInsets.all(24),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Edit Employee',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 20),
                CustomTextField(
                  label: 'Name',
                  controller: nameController,
                  validator: (value) => value?.isEmpty ?? true ? 'Name is required' : null,
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Role',
                  controller: roleController,
                  validator: (value) => value?.isEmpty ?? true ? 'Role is required' : null,
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Department',
                  controller: departmentController,
                  validator: (value) => value?.isEmpty ?? true ? 'Department is required' : null,
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Salary',
                  controller: salaryController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value?.isEmpty ?? true) return 'Salary is required';
                    if (double.tryParse(value!) == null) return 'Enter valid salary';
                    return null;
                  },
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'Cancel',
                        onPressed: () => Get.back(),
                        isOutlined: true,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        text: 'Update',
                        onPressed: () {
                          if (formKey.currentState?.validate() ?? false) {
                            employeeController.updateEmployee(
                              employee.id,
                              nameController.text.trim(),
                              roleController.text.trim(),
                              departmentController.text.trim(),
                              double.parse(salaryController.text),
                            );
                            Get.back();
                            Get.snackbar(
                              'Success',
                              'Employee updated successfully',
                              backgroundColor: AppColors.success,
                              colorText: Colors.white,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Employee employee) {
    Get.dialog(
      AlertDialog(
        title: Text('Delete Employee'),
        content: Text('Are you sure you want to delete ${employee.name}?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              employeeController.deleteEmployee(employee.id);
              Get.back();
              Get.snackbar(
                'Success',
                'Employee deleted successfully',
                backgroundColor: AppColors.success,
                colorText: Colors.white,
              );
            },
            child: Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}
