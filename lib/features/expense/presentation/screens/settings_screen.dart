import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/core/constants/spacing.dart';
import 'package:my_expenses/features/expense/data/local_database/hive_database_service.dart';
import 'package:my_expenses/features/expense/presentation/providers/category_provider.dart';
import 'package:my_expenses/features/expense/presentation/providers/expense_provider.dart';
import 'package:provider/provider.dart';

/// Settings screen for managing application data and preferences.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  /// Clears all local data and reloads the providers.
  Future<void> _clearAllData(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data'),
        content: const Text(
          'Are you sure you want to delete all transactions and custom categories? '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Clear Data',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      // Clear the Hive boxes
      await HiveDatabaseService.expensesBox.clear();
      await HiveDatabaseService.categoriesBox.clear();

      // Reload providers so the UI updates
      if (!context.mounted) return;
      await context.read<CategoryProvider>().loadCategories();
      
      if (!context.mounted) return;
      await context.read<ExpenseProvider>().loadExpenses();
      
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All data has been cleared')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const Text(
            'Data Management',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: AppColors.error),
            title: const Text(
              'Clear All Data',
              style: TextStyle(color: AppColors.error),
            ),
            subtitle: const Text(
              'Permanently delete all expenses and categories',
            ),
            onTap: () => _clearAllData(context),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            tileColor: AppColors.surface,
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text(
            'About',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          ListTile(
            leading: const Icon(
              Icons.info_outline,
              color: AppColors.textPrimary,
            ),
            title: const Text('About Ledgerly'),
            subtitle: const Text(
              'Educational Portfolio Project\nVersion 1.0.0',
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            tileColor: AppColors.surface,
          ),
        ],
      ),
    );
  }
}
