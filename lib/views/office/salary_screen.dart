import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/salary_controller.dart';
import '../../models/salary_model.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../utils/app_colors.dart';
import 'package:intl/intl.dart';

class SalaryScreen extends StatelessWidget {
  final salaryController = Get.find<SalaryController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Salary Management',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => _showAddSalaryDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIncomeOverview(),
            SizedBox(height: 24),
            _buildFrequencyOverview(),
            SizedBox(height: 24),
            _buildSalaryList(),
          ],
        ),
      ),
    );
  }

  Widget _buildIncomeOverview() {
    return Obx(() => Row(
      children: [
        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                Icon(Icons.trending_up, color: AppColors.success, size: 32),
                SizedBox(height: 8),
                Text(
                  '\$${salaryController.getMonthlyIncome().toStringAsFixed(0)}',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.success,
                  ),
                ),
                Text(
                  'Monthly Income',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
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
                Icon(Icons.calendar_month, color: AppColors.primary, size: 32),
                SizedBox(height: 8),
                Text(
                  '\$${(salaryController.getYearlyIncome() / 1000).toStringAsFixed(0)}K',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Yearly Income',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }

  Widget _buildFrequencyOverview() {
    return Obx(() {
      final frequencyOverview = salaryController.getFrequencyOverview();
      
      return GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Income Sources by Frequency',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            if (frequencyOverview.isEmpty)
              Center(
                child: Text(
                  'No income sources found',
                  style: GoogleFonts.inter(color: Colors.grey[600]),
                ),
              )
            else
              ...frequencyOverview.entries.map((entry) => 
                Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(
                        _getFrequencyIcon(entry.key),
                        color: _getFrequencyColor(entry.key),
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          entry.key.name.toUpperCase(),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: _getFrequencyColor(entry.key).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${entry.value} ${entry.value == 1 ? 'source' : 'sources'}',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _getFrequencyColor(entry.key),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ).toList(),
          ],
        ),
      );
    });
  }

  Widget _buildSalaryList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Income Sources',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 16),
        Obx(() {
          if (salaryController.salaries.isEmpty) {
            return GlassCard(
              child: Center(
                child: Column(
                  children: [
                    Icon(Icons.attach_money, size: 64, color: Colors.grey[400]),
                    SizedBox(height: 16),
                    Text(
                      'No income sources found',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: salaryController.salaries.length,
            itemBuilder: (context, index) {
              final salary = salaryController.salaries[index];
              return _buildSalaryCard(salary);
            },
          );
        }),
      ],
    );
  }

  Widget _buildSalaryCard(Salary salary) {
    return GlassCard(
      margin: EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _getFrequencyColor(salary.frequency).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getFrequencyIcon(salary.frequency),
              color: _getFrequencyColor(salary.frequency),
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  salary.sourceName,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getFrequencyColor(salary.frequency).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        salary.frequency.name.toUpperCase(),
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: _getFrequencyColor(salary.frequency),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Received ${DateFormat('MMM dd, yyyy').format(salary.receivedDate)}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${salary.amount.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.success,
                ),
              ),
              PopupMenuButton(
                icon: Icon(Icons.more_vert, color: Colors.grey[400]),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: Text('Delete'),
                    value: 'delete',
                  ),
                ],
                onSelected: (value) {
                  if (value == 'delete') {
                    salaryController.deleteSalary(salary.id);
                    Get.snackbar(
                      'Success',
                      'Income source deleted successfully',
                      backgroundColor: AppColors.success,
                      colorText: Colors.white,
                    );
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddSalaryDialog(BuildContext context) {
    final sourceNameController = TextEditingController();
    final amountController = TextEditingController();
    final formKey = GlobalKey<FormState>();
    SalaryFrequency selectedFrequency = SalaryFrequency.monthly;

    Get.dialog(
      Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: StatefulBuilder(
          builder: (context, setState) => Container(
            padding: EdgeInsets.all(24),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Add Income Source',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomTextField(
                    label: 'Source Name',
                    controller: sourceNameController,
                    validator: (value) => value?.isEmpty ?? true ? 'Source name is required' : null,
                  ),
                  SizedBox(height: 16),
                  CustomTextField(
                    label: 'Amount',
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value?.isEmpty ?? true) return 'Amount is required';
                      if (double.tryParse(value!) == null) return 'Enter valid amount';
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Frequency',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  DropdownButtonFormField<SalaryFrequency>(
                    value: selectedFrequency,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: SalaryFrequency.values.map((frequency) {
                      return DropdownMenuItem(
                        value: frequency,
                        child: Text(frequency.name.toUpperCase()),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() => selectedFrequency = value!);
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
                              salaryController.addSalary(
                                sourceNameController.text.trim(),
                                double.parse(amountController.text),
                                selectedFrequency,
                              );
                              Get.back();
                              Get.snackbar(
                                'Success',
                                'Income source added successfully',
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
      ),
    );
  }

  Color _getFrequencyColor(SalaryFrequency frequency) {
    switch (frequency) {
      case SalaryFrequency.weekly:
        return AppColors.accent;
      case SalaryFrequency.monthly:
        return AppColors.primary;
      case SalaryFrequency.yearly:
        return AppColors.success;
    }
  }

  IconData _getFrequencyIcon(SalaryFrequency frequency) {
    switch (frequency) {
      case SalaryFrequency.weekly:
        return Icons.calendar_view_week;
      case SalaryFrequency.monthly:
        return Icons.calendar_month;
      case SalaryFrequency.yearly:
        return Icons.calendar_month;
    }
  }
}
