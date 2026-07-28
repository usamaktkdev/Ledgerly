import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/core/constants/spacing.dart';
import 'package:my_expenses/core/utils/currency_formatter.dart';
import 'package:my_expenses/core/utils/date_extensions.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';

/// A list tile representing a single transaction.
///
/// We extract this into its own widget to keep lists clean and reusable.
/// For example, we can use this exact same tile in the History screen.
class TransactionTile extends StatelessWidget {
  final Expense expense;
  final VoidCallback? onTap;

  const TransactionTile({super.key, required this.expense, this.onTap});

  @override
  Widget build(BuildContext context) {
    final isIncome = expense.category.type == TransactionType.income;
    final amountColor = isIncome ? AppColors.success : AppColors.textPrimary;
    final amountPrefix = isIncome ? '+' : '-';

    // Parse the icon string to an actual IconData (simplified for this example)
    // In a real app, we might use a map of string to IconData.
    // For now, we just show a generic icon if parsing fails.
    IconData getIcon() {
      switch (expense.category.iconName) {
        case 'attach_money':
          return Icons.attach_money;
        case 'restaurant':
          return Icons.restaurant;
        case 'directions_car':
          return Icons.directions_car;
        case 'shopping_bag':
          return Icons.shopping_bag;
        default:
          return Icons.category;
      }
    }

    // Parse the hex color string to an actual Color
    Color getColor() {
      try {
        final hexCode = expense.category.colorHex.replaceAll('#', '');
        return Color(int.parse('FF$hexCode', radix: 16));
      } catch (e) {
        return AppColors.primary;
      }
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.sm,
          horizontal: AppSpacing.md,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: getColor().withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(getIcon(), color: getColor()),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    expense.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    expense.date.toFriendlyDateString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '$amountPrefix${CurrencyFormatter.format(expense.amount)}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: amountColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
