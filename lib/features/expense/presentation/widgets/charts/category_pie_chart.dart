import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';

/// A Pie Chart showing expenses broken down by category.
class CategoryPieChart extends StatelessWidget {
  final List<Expense> expenses;

  const CategoryPieChart({super.key, required this.expenses});

  @override
  Widget build(BuildContext context) {
    // Filter only expenses (we usually don't mix income and expense in a pie chart)
    final expenseTransactions = expenses
        .where((e) => e.category.type == TransactionType.expense)
        .toList();

    if (expenseTransactions.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'Not enough data for chart',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      );
    }

    // Group by category name and sum amounts
    final Map<String, double> categoryTotals = {};
    for (var expense in expenseTransactions) {
      final catName = expense.category.name;
      categoryTotals[catName] = (categoryTotals[catName] ?? 0) + expense.amount;
    }

    final totalExpense = categoryTotals.values.fold(
      0.0,
      (sum, item) => sum + item,
    );

    int colorIndex = 0;
    final colors = [
      AppColors.primary,
      AppColors.error,
      AppColors.warning,
      AppColors.info,
      Colors.purple,
      Colors.teal,
    ];

    final pieChartData = categoryTotals.entries.map((entry) {
      final percentage = (entry.value / totalExpense) * 100;
      final color = colors[colorIndex % colors.length];
      colorIndex++;

      return PieChartSectionData(
        color: color,
        value: entry.value,
        title: '${percentage.toStringAsFixed(0)}%',
        radius: 50,
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();

    return SizedBox(
      height: 250,
      child: PieChart(
        PieChartData(
          sections: pieChartData,
          centerSpaceRadius: 40,
          sectionsSpace: 2,
        ),
      ),
    );
  }
}
