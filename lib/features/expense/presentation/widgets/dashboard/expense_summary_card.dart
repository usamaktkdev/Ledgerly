import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/core/constants/spacing.dart';
import 'package:my_expenses/core/utils/currency_formatter.dart';
import 'package:my_expenses/features/expense/presentation/providers/expense_provider.dart';
import 'package:provider/provider.dart';

/// A card that displays the total balance, income, and expenses.
///
/// We keep this widget separate from the DashboardScreen to ensure the screen
/// doesn't become too large and hard to read.
class ExpenseSummaryCard extends StatelessWidget {
  const ExpenseSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    // We use context.watch to listen to changes in ExpenseProvider.
    // When expenses change, this card will automatically rebuild.
    final provider = context.watch<ExpenseProvider>();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Balance',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            CurrencyFormatter.format(provider.totalBalance),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: -1,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              _buildStatColumn(
                'Income',
                provider.totalIncome,
                Icons.arrow_downward,
                AppColors.success,
              ),
              const Spacer(),
              _buildStatColumn(
                'Expense',
                provider.totalExpense,
                Icons.arrow_upward,
                AppColors.error,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(
    String label,
    double amount,
    IconData icon,
    Color iconColor,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 16),
        ),
        const SizedBox(width: AppSpacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
            Text(
              CurrencyFormatter.format(amount),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
