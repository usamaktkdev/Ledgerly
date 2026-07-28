import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/core/constants/spacing.dart';
import 'package:my_expenses/features/expense/presentation/providers/expense_provider.dart';
import 'package:my_expenses/features/expense/presentation/widgets/dashboard/transaction_tile.dart';
import 'package:provider/provider.dart';

/// Screen displaying the full history of transactions.
class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Transaction History'),
        automaticallyImplyLeading: false, // Hidden because it's in a tab
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final expenses = provider.recentExpenses;

          if (expenses.isEmpty) {
            return const Center(
              child: Text(
                'No transactions found.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.md),
            itemCount: expenses.length,
            separatorBuilder: (context, index) => const Divider(height: 1),
            itemBuilder: (context, index) {
              return TransactionTile(
                expense: expenses[index],
                onTap: () {
                  // Future: open edit screen or details bottom sheet
                },
              );
            },
          );
        },
      ),
    );
  }
}
