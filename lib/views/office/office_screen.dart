import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/employee_controller.dart';
import '../../widgets/glass_card.dart';
import '../../utils/app_colors.dart';
import 'employees_screen.dart';
import 'leaves_screen.dart';
import 'salary_screen.dart';

class OfficeScreen extends StatelessWidget {
  final employeeController = Get.find<EmployeeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Office Management',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOverviewCards(),
            SizedBox(height: 24),
            _buildManagementOptions(),
            SizedBox(height: 24),
            _buildQuickStats(),
          ],
        ),
      ),
    );
  }

  Widget _buildOverviewCards() {
    return Obx(() => Row(
      children: [
        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                Icon(Icons.people, color: AppColors.primary, size: 32),
                SizedBox(height: 8),
                Text(
                  '${employeeController.employees.length}',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Total Employees',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                Icon(Icons.event_busy, color: AppColors.warning, size: 32),
                SizedBox(height: 8),
                Text(
                  '${employeeController.getActiveLeaves()}',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.warning,
                  ),
                ),
                Text(
                  'Active Leaves',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                Icon(Icons.attach_money, color: AppColors.success, size: 32),
                SizedBox(height: 8),
                Text(
                  '\$${(employeeController.getTotalSalaryExpense() / 1000).toStringAsFixed(0)}K',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.success,
                  ),
                ),
                Text(
                  'Total Salaries',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }

  Widget _buildManagementOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Management Options',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.2,
          children: [
            _buildManagementCard(
              'Employee Management',
              'Manage employee records',
              Icons.people_outline,
              AppColors.primary,
              () => Get.to(() => EmployeesScreen()),
            ),
            _buildManagementCard(
              'Leave Management',
              'Track employee leaves',
              Icons.event_busy_outlined,
              AppColors.warning,
              () => Get.to(() => LeavesScreen()),
            ),
            _buildManagementCard(
              'Salary Management',
              'Manage salary records',
              Icons.attach_money_outlined,
              AppColors.success,
              () => Get.to(() => SalaryScreen()),
            ),
            _buildManagementCard(
              'Reports',
              'Generate reports',
              Icons.analytics_outlined,
              AppColors.accent,
              () => _showComingSoon(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildManagementCard(
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GlassCard(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 40),
          SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Obx(() {
      final departmentCounts = employeeController.getDepartmentCounts();
      
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Department Overview',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 16),
          if (departmentCounts.isEmpty)
            GlassCard(
              child: Center(
                child: Text(
                  'No departments found',
                  style: GoogleFonts.poppins(color: Colors.grey[600]),
                ),
              ),
            )
          else
            ...departmentCounts.entries.map((entry) => 
              GlassCard(
                margin: EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.domain,
                        color: AppColors.accent,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        entry.key,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '${entry.value} ${entry.value == 1 ? 'employee' : 'employees'}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ).toList(),
        ],
      );
    });
  }

  void _showComingSoon() {
    Get.snackbar(
      'Coming Soon',
      'This feature will be available in the next update',
      backgroundColor: AppColors.accent,
      colorText: Colors.white,
    );
  }
}
