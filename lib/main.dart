import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:my_expenses/core/routing/app_router.dart';
import 'package:my_expenses/core/theme/app_theme.dart';
import 'package:my_expenses/features/expense/data/local_database/hive_database_service.dart';
import 'package:my_expenses/features/expense/data/repository/expense_repository_impl.dart';
import 'package:my_expenses/features/expense/presentation/providers/category_provider.dart';
import 'package:my_expenses/features/expense/presentation/providers/expense_provider.dart';

void main() async {
  // Ensure Flutter is fully initialized before we run async operations like Hive init.
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize our local database (Hive)
  await HiveDatabaseService.init();

  // We instantiate our repository once and pass it to our providers.
  // This is a simple form of Dependency Injection (DI).
  final expenseRepository = ExpenseRepositoryImpl();

  runApp(
    // MultiProvider allows us to provide multiple objects to our widget tree
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CategoryProvider(expenseRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => ExpenseProvider(expenseRepository),
        ),
      ],
      child: const MyExpensesApp(),
    ),
  );
}

class MyExpensesApp extends StatelessWidget {
  const MyExpensesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false, // Clean UI, no debug banner
      theme: AppTheme.lightTheme,
      initialRoute: AppRouter.main,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
