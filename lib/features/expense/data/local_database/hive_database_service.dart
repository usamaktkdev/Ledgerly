import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_expenses/features/expense/data/models/expense_category_model.dart';
import 'package:my_expenses/features/expense/data/models/expense_model.dart';

/// Service responsible for initializing Hive and providing access to boxes.
///
/// We keep all Hive-specific initialization here to ensure our `main.dart`
/// remains clean and readable.
class HiveDatabaseService {
  static const String expensesBoxName = 'expensesBox';
  static const String categoriesBoxName = 'categoriesBox';

  /// Initializes Hive, registers type adapters, and opens the required boxes.
  static Future<void> init() async {
    // Initializes Hive with the path to the app's document directory.
    await Hive.initFlutter();

    // Register our generated TypeAdapters so Hive knows how to serialize our models.
    // Ensure we don't register them twice if this is called multiple times.
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ExpenseCategoryModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ExpenseModelAdapter());
    }

    // Open the boxes so they are ready for read/write operations.
    await Hive.openBox<ExpenseModel>(expensesBoxName);
    await Hive.openBox<ExpenseCategoryModel>(categoriesBoxName);
  }

  /// Provides access to the expenses box.
  static Box<ExpenseModel> get expensesBox =>
      Hive.box<ExpenseModel>(expensesBoxName);

  /// Provides access to the categories box.
  static Box<ExpenseCategoryModel> get categoriesBox =>
      Hive.box<ExpenseCategoryModel>(categoriesBoxName);
}
