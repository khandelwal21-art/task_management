import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/employee_controller.dart';
import '../../models/employee_model.dart';
import '../../widgets/glass_card.dart';
import '../../utils/app_colors.dart';
import 'package:intl/intl.dart';

class LeavesScreen extends StatelessWidget {
  final employeeController = Get.find<EmployeeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Leave Management',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Obx(() {
        if (employeeController.allLeaves.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.event_busy, size: 80, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text(
                  'No leaves found',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLeaveStats(),
              SizedBox(height: 24),
              _buildLeavesList(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildLeaveStats() {
    return Obx(() {
      final pendingLeaves = employeeController.allLeaves
          .where((leave) => leave.status == LeaveStatus.pending).length;
      final approvedLeaves = employeeController.allLeaves
          .where((leave) => leave.status == LeaveStatus.approved).length;
      final rejectedLeaves = employeeController.allLeaves
          .where((leave) => leave.status == LeaveStatus.rejected).length;

      return Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Pending',
              pendingLeaves.toString(),
              Icons.pending,
              AppColors.warning,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Approved',
              approvedLeaves.toString(),
              Icons.check_circle,
              AppColors.success,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Rejected',
              rejectedLeaves.toString(),
              Icons.cancel,
              AppColors.error,
            ),
          ),
        ],
      );
    });
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return GlassCard(
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeavesList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'All Leaves',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 16),
        Obx(() => ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: employeeController.allLeaves.length,
          itemBuilder: (context, index) {
            final leave = employeeController.allLeaves[index];
            final employee = employeeController.employees.firstWhere(
              (emp) => emp.leaves.any((l) => l.id == leave.id),
              orElse: () => Employee(
                id: '',
                name: 'Unknown',
                role: '',
                department: '',
                startDate: DateTime.now(),
              ),
            );
            return _buildLeaveCard(leave, employee);
          },
        )),
      ],
    );
  }

  Widget _buildLeaveCard(Leave leave, Employee employee) {
    return GlassCard(
      margin: EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Text(
                  employee.name.isNotEmpty 
                      ? employee.name.substring(0, 1).toUpperCase()
                      : '?',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.name,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      employee.role,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getStatusColor(leave.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  leave.status.name.toUpperCase(),
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: _getStatusColor(leave.status),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Icon(
                _getLeaveTypeIcon(leave.type),
                size: 16,
                color: _getLeaveTypeColor(leave.type),
              ),
              SizedBox(width: 8),
              Text(
                leave.type.name.toUpperCase(),
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _getLeaveTypeColor(leave.type),
                ),
              ),
              Spacer(),
              Text(
                '${DateFormat('MMM dd').format(leave.startDate)} - ${DateFormat('MMM dd').format(leave.endDate)}',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            leave.reason,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.grey[700],
            ),
          ),
          if (leave.status == LeaveStatus.pending) ...[
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      employeeController.updateLeaveStatus(leave.id, LeaveStatus.approved);
                      Get.snackbar(
                        'Success',
                        'Leave approved successfully',
                        backgroundColor: AppColors.success,
                        colorText: Colors.white,
                      );
                    },
                    icon: Icon(Icons.check, size: 16),
                    label: Text('Approve'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      employeeController.updateLeaveStatus(leave.id, LeaveStatus.rejected);
                      Get.snackbar(
                        'Success',
                        'Leave rejected successfully',
                        backgroundColor: AppColors.error,
                        colorText: Colors.white,
                      );
                    },
                    icon: Icon(Icons.close, size: 16),
                    label: Text('Reject'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.error,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Color _getStatusColor(LeaveStatus status) {
    switch (status) {
      case LeaveStatus.pending:
        return AppColors.warning;
      case LeaveStatus.approved:
        return AppColors.success;
      case LeaveStatus.rejected:
        return AppColors.error;
    }
  }

  Color _getLeaveTypeColor(LeaveType type) {
    switch (type) {
      case LeaveType.sick:
        return AppColors.error;
      case LeaveType.casual:
        return AppColors.primary;
      case LeaveType.earned:
        return AppColors.success;
    }
  }

  IconData _getLeaveTypeIcon(LeaveType type) {
    switch (type) {
      case LeaveType.sick:
        return Icons.local_hospital;
      case LeaveType.casual:
        return Icons.beach_access;
      case LeaveType.earned:
        return Icons.star;
    }
  }
}
