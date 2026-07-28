import 'package:flutter/material.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/presentation/screens/add_expense_screen.dart';
import 'package:my_expenses/features/expense/presentation/screens/main_screen.dart';
import 'package:my_expenses/features/expense/presentation/screens/settings_screen.dart';

class AppRouter {
  static const String main = '/';
  static const String addExpense = '/add-expense';
  static const String settings = '/settings';

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case main:
        return MaterialPageRoute(builder: (_) => const MainScreen());
      case addExpense:
        final expenseToEdit = routeSettings.arguments as Expense?;
        return MaterialPageRoute(
          builder: (_) => AddExpenseScreen(expenseToEdit: expenseToEdit),
        );
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: Center(
              child: Text('No route defined for ${routeSettings.name}'),
            ),
          ),
        );
    }
  }
}
