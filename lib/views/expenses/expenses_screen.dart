import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../controllers/expense_controller.dart';
import '../../models/expense_model.dart';
import '../../widgets/glass_card.dart';
import '../../utils/app_colors.dart';
import 'add_expense_screen.dart';
import 'package:intl/intl.dart';

class ExpensesScreen extends StatelessWidget {
  final expenseController = Get.find<ExpenseController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Expenses',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => Get.to(() => AddExpenseScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryCards(),
            SizedBox(height: 24),
            _buildExpenseChart(),
            SizedBox(height: 24),
            _buildCategoryFilter(),
            SizedBox(height: 16),
            _buildExpensesList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Obx(() => Row(
      children: [
        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                Icon(Icons.account_balance_wallet, color: AppColors.primary, size: 32),
                SizedBox(height: 8),
                Text(
                  '\$${expenseController.getTotalExpenses().toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                Text(
                  'Total Expenses',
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
                Icon(Icons.calendar_month, color: AppColors.warning, size: 32),
                SizedBox(height: 8),
                Text(
                  '\$${expenseController.getMonthlyTotal().toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.warning,
                  ),
                ),
                Text(
                  'This Month',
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

  Widget _buildExpenseChart() {
    return Obx(() {
      final categoryTotals = expenseController.getCategoryTotals();
      if (categoryTotals.isEmpty) {
        return GlassCard(
          child: Center(
            child: Text(
              'No expenses to display',
              style: GoogleFonts.poppins(color: Colors.grey[600]),
            ),
          ),
        );
      }

      return GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Expense Breakdown',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 16),
            Container(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: _buildPieChartSections(categoryTotals),
                  centerSpaceRadius: 40,
                  sectionsSpace: 2,
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  List<PieChartSectionData> _buildPieChartSections(Map<String, double> categoryTotals) {
    final colors = [
      AppColors.primary,
      AppColors.accent,
      AppColors.warning,
      AppColors.error,
      AppColors.success,
    ];
    
    int colorIndex = 0;
    return categoryTotals.entries.map((entry) {
      final color = colors[colorIndex % colors.length];
      colorIndex++;
      
      return PieChartSectionData(
        value: entry.value,
        title: '${entry.key}\n\$${entry.value.toStringAsFixed(0)}',
        color: color,
        radius: 60,
        titleStyle: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
  }

  Widget _buildCategoryFilter() {
    return Obx(() {
      final categories = ['All'] + expenseController.getCategories();
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: categories.map((category) {
            final isSelected = expenseController.selectedCategory.value == category;
            return Padding(
              padding: EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(category),
                selected: isSelected,
                onSelected: (selected) {
                  expenseController.selectedCategory.value = category;
                },
                selectedColor: AppColors.primary.withOpacity(0.2),
                checkmarkColor: AppColors.primary,
              ),
            );
          }).toList(),
        ),
      );
    });
  }

  Widget _buildExpensesList() {
    return Obx(() {
      final filteredExpenses = expenseController.getFilteredExpenses();
      if (filteredExpenses.isEmpty) {
        return GlassCard(
          child: Center(
            child: Column(
              children: [
                Icon(Icons.receipt_long, size: 64, color: Colors.grey[400]),
                SizedBox(height: 16),
                Text(
                  'No expenses found',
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

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Expenses',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: filteredExpenses.length,
            itemBuilder: (context, index) {
              final expense = filteredExpenses[index];
              return _buildExpenseCard(expense);
            },
          ),
        ],
      );
    });
  }

  Widget _buildExpenseCard(Expense expense) {
    return GlassCard(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              _getCategoryIcon(expense.category),
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.category,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (expense.description.isNotEmpty) ...[
                  SizedBox(height: 2),
                  Text(
                    expense.description,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
                SizedBox(height: 2),
                Text(
                  DateFormat('MMM dd, yyyy').format(expense.timestamp),
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${expense.amount.toStringAsFixed(2)}',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.error,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: _getTypeColor(expense.type).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  expense.type.name.toUpperCase(),
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: _getTypeColor(expense.type),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(width: 8),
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
                expenseController.deleteExpense(expense.id);
                Get.snackbar(
                  'Success',
                  'Expense deleted successfully',
                  backgroundColor: AppColors.success,
                  colorText: Colors.white,
                );
              }
            },
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food':
        return Icons.restaurant;
      case 'transport':
        return Icons.directions_car;
      case 'utilities':
        return Icons.electrical_services;
      case 'entertainment':
        return Icons.movie;
      case 'shopping':
        return Icons.shopping_bag;
      case 'health':
        return Icons.local_hospital;
      default:
        return Icons.receipt;
    }
  }

  Color _getTypeColor(ExpenseType type) {
    switch (type) {
      case ExpenseType.daily:
        return AppColors.success;
      case ExpenseType.monthly:
        return AppColors.warning;
      case ExpenseType.yearly:
        return AppColors.error;
    }
  }
}
