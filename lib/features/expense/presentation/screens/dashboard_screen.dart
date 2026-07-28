import 'package:flutter/material.dart';
import 'package:my_expenses/core/constants/colors.dart';
import 'package:my_expenses/core/constants/spacing.dart';
import 'package:my_expenses/core/routing/app_router.dart';
import 'package:my_expenses/features/expense/presentation/providers/expense_provider.dart';
import 'package:my_expenses/features/expense/presentation/widgets/dashboard/expense_summary_card.dart';
import 'package:my_expenses/features/expense/presentation/widgets/dashboard/recent_transactions_list.dart';
import 'package:provider/provider.dart';

/// The main entry point of the app, displaying the summary and recent items.
///
/// We keep this file small by extracting complex pieces into separate widgets
/// (ExpenseSummaryCard, RecentTransactionsList).
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Expenses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.settings);
            },
          ),
        ],
      ),
      // We use a SafeArea to ensure we don't draw under the notch or status bar.
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            // Context is used in Provider to reload data.
            await context.read<ExpenseProvider>().loadExpenses();
          },
          child: SingleChildScrollView(
            // Always scrollable so pull-to-refresh works even if content is small
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: AppSpacing.lg),
                ExpenseSummaryCard(),
                SizedBox(height: AppSpacing.xl),
                RecentTransactionsList(),
                // Extra spacing at the bottom to avoid FloatingActionButton overlapping last item
                SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.addExpense);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
