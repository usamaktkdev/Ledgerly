import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/core/constants/spacing.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/domain/entities/expense_category.dart';
import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';
import 'package:my_expenses/features/expense/presentation/providers/category_provider.dart';
import 'package:my_expenses/features/expense/presentation/providers/expense_provider.dart';
import 'package:my_expenses/features/expense/presentation/widgets/forms/amount_input_field.dart';
import 'package:my_expenses/features/expense/presentation/widgets/forms/category_selector.dart';
import 'package:my_expenses/features/expense/presentation/widgets/forms/transaction_type_toggle.dart';
import 'package:my_expenses/shared/widgets/custom_button.dart';
import 'package:my_expenses/shared/widgets/custom_text_field.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

/// Screen for adding or editing an expense.
///
/// We use a StatefulWidget because we need to manage temporary form state
/// (like what the user is currently typing) before saving it to the Provider.
class AddExpenseScreen extends StatefulWidget {
  final Expense? expenseToEdit;

  const AddExpenseScreen({super.key, this.expenseToEdit});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  // Global key to identify the form and run validation
  final _formKey = GlobalKey<FormState>();

  // Controllers for text input
  late final TextEditingController _amountController;
  late final TextEditingController _titleController;
  late final TextEditingController _notesController;

  // Local state for non-text inputs
  TransactionType _selectedType = TransactionType.expense;
  ExpenseCategory? _selectedCategory;
  final DateTime _selectedDate = DateTime.now(); // Keeping it simple for now

  @override
  void initState() {
    super.initState();
    // Initialize controllers with existing data if we are editing
    _amountController = TextEditingController(
      text: widget.expenseToEdit?.amount.toString() ?? '',
    );
    _titleController = TextEditingController(
      text: widget.expenseToEdit?.title ?? '',
    );
    _notesController = TextEditingController(
      text: widget.expenseToEdit?.notes ?? '',
    );

    if (widget.expenseToEdit != null) {
      _selectedType = widget.expenseToEdit!.category.type;
      _selectedCategory = widget.expenseToEdit!.category;
    }
  }

  @override
  void dispose() {
    // Always dispose controllers to avoid memory leaks
    _amountController.dispose();
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveExpense() {
    // Validate runs all validator functions in the form fields.
    if (_formKey.currentState!.validate()) {
      if (_selectedCategory == null) {
        // Show a snackbar if category isn't selected since it's not a standard form field.
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a category')),
        );
        return;
      }

      final expense = Expense(
        id:
            widget.expenseToEdit?.id ??
            const Uuid().v4(), // Generate new ID if not editing
        title: _titleController.text.trim(),
        amount: double.parse(_amountController.text),
        date: _selectedDate,
        category: _selectedCategory!,
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      );

      // Call the provider to save the data
      context.read<ExpenseProvider>().addExpense(expense);

      // Close the screen
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    // We watch the CategoryProvider so we can display the list of categories.
    final categoryProvider = context.watch<CategoryProvider>();

    // Filter categories based on the selected type (Income/Expense)
    final categoriesToDisplay = _selectedType == TransactionType.expense
        ? categoryProvider.expenseCategories
        : categoryProvider.incomeCategories;

    return Scaffold(
      backgroundColor: AppColors.surface, // Clean white background for forms
      appBar: AppBar(
        title: Text(
          widget.expenseToEdit == null ? 'Add Transaction' : 'Edit Transaction',
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TransactionTypeToggle(
                  selectedType: _selectedType,
                  onChanged: (type) {
                    setState(() {
                      _selectedType = type;
                      // Reset category selection when switching types
                      _selectedCategory = null;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.xl),

                AmountInputField(controller: _amountController),
                const SizedBox(height: AppSpacing.lg),

                CustomTextField(
                  label: 'Title',
                  hint: 'e.g., Groceries',
                  controller: _titleController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.lg),

                CategorySelector(
                  categories: categoriesToDisplay,
                  selectedCategory: _selectedCategory,
                  onCategorySelected: (category) {
                    setState(() {
                      _selectedCategory = category;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.lg),

                CustomTextField(
                  label: 'Notes (Optional)',
                  hint: 'Add any extra details here...',
                  controller: _notesController,
                  maxLines: 3,
                ),
                const SizedBox(height: AppSpacing.xxl),

                CustomButton(text: 'Save Transaction', onPressed: _saveExpense),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
