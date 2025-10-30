import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../controllers/expense_controller.dart';
import '../../models/expense_model.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/glass_card.dart';
import '../../utils/app_colors.dart';

class AddExpenseScreen extends StatefulWidget {
  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _categoryController = TextEditingController();
  final _amountController = TextEditingController();
  final _descriptionController = TextEditingController();
  final expenseController = Get.find<ExpenseController>();
  
  ExpenseType _selectedType = ExpenseType.daily;
  String _selectedCategory = '';

  final List<String> _predefinedCategories = [
    'Food',
    'Transport',
    'Utilities',
    'Entertainment',
    'Shopping',
    'Health',
    'Education',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Add Expense',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Category',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    _buildCategorySelector(),
                    SizedBox(height: 16),
                    CustomTextField(
                      label: 'Amount',
                      hint: 'Enter amount',
                      controller: _amountController,
                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return 'Amount is required';
                        }
                        if (double.tryParse(value!) == null) {
                          return 'Enter a valid amount';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    CustomTextField(
                      label: 'Description (Optional)',
                      hint: 'Enter description',
                      controller: _descriptionController,
                      maxLines: 3,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Type',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    _buildTypeSelector(),
                  ],
                ),
              ),
              SizedBox(height: 24),
              CustomButton(
                text: 'Add Expense',
                onPressed: _addExpense,
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _predefinedCategories.map((category) {
        final isSelected = _selectedCategory == category;
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedCategory = category;
              _categoryController.text = category;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected 
                  ? AppColors.primary.withOpacity(0.2)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected 
                    ? AppColors.primary
                    : Colors.grey[300]!,
              ),
            ),
            child: Text(
              category,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected 
                    ? AppColors.primary
                    : Colors.grey[700],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTypeSelector() {
    return Row(
      children: ExpenseType.values.map((type) {
        final isSelected = _selectedType == type;
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: type != ExpenseType.values.last ? 8 : 0),
            child: GestureDetector(
              onTap: () => setState(() => _selectedType = type),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? _getTypeColor(type).withOpacity(0.2)
                      : Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected 
                        ? _getTypeColor(type)
                        : Colors.grey[300]!,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      _getTypeIcon(type),
                      color: isSelected 
                          ? _getTypeColor(type)
                          : Colors.grey[600],
                      size: 24,
                    ),
                    SizedBox(height: 4),
                    Text(
                      _getTypeText(type),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        color: isSelected 
                            ? _getTypeColor(type)
                            : Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  void _addExpense() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_selectedCategory.isEmpty) {
        Get.snackbar(
          'Error',
          'Please select a category',
          backgroundColor: AppColors.error,
          colorText: Colors.white,
        );
        return;
      }

      expenseController.addExpense(
        _selectedCategory,
        double.parse(_amountController.text),
        _descriptionController.text.trim(),
        _selectedType,
      );
      
      Get.back();
      Get.snackbar(
        'Success',
        'Expense added successfully!',
        backgroundColor: AppColors.success,
        colorText: Colors.white,
      );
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

  IconData _getTypeIcon(ExpenseType type) {
    switch (type) {
      case ExpenseType.daily:
        return Icons.today;
      case ExpenseType.monthly:
        return Icons.calendar_month;
      case ExpenseType.yearly:
        return Icons.calendar_month;
    }
  }

  String _getTypeText(ExpenseType type) {
    switch (type) {
      case ExpenseType.daily:
        return 'Daily';
      case ExpenseType.monthly:
        return 'Monthly';
      case ExpenseType.yearly:
        return 'Yearly';
    }
  }

  @override
  void dispose() {
    _categoryController.dispose();
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
