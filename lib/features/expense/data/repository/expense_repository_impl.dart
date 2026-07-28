import 'package:my_expenses/features/expense/data/local_database/hive_database_service.dart';
import 'package:my_expenses/features/expense/data/models/expense_category_model.dart';
import 'package:my_expenses/features/expense/data/models/expense_model.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/domain/entities/expense_category.dart';
import 'package:my_expenses/features/expense/domain/repository/expense_repository_interface.dart';

/// Concrete implementation of our ExpenseRepositoryInterface using Hive.
///
/// This class handles the translation between our pure Domain Entities
/// and our Hive Data Models. The rest of the app only talks to the Interface.
class ExpenseRepositoryImpl implements ExpenseRepositoryInterface {
  // --- Expenses ---

  @override
  Future<void> addExpense(Expense expense) async {
    final model = ExpenseModel.fromEntity(expense);
    // We use the ID as the Hive key so we can easily look it up or delete it later.
    await HiveDatabaseService.expensesBox.put(model.id, model);
  }

  @override
  Future<void> updateExpense(Expense expense) async {
    // In Hive, updating is the same as putting it again with the same key.
    final model = ExpenseModel.fromEntity(expense);
    await HiveDatabaseService.expensesBox.put(model.id, model);
  }

  @override
  Future<void> deleteExpense(String id) async {
    await HiveDatabaseService.expensesBox.delete(id);
  }

  @override
  Future<List<Expense>> getAllExpenses() async {
    // Read all values from the box, and map each model back to a pure domain entity.
    final models = HiveDatabaseService.expensesBox.values.toList();

    return models.map((model) {
      return model.toEntity();
    }).toList();
  }

  // --- Categories ---

  @override
  Future<void> addCategory(ExpenseCategory category) async {
    final model = ExpenseCategoryModel.fromEntity(category);
    await HiveDatabaseService.categoriesBox.put(model.id, model);
  }

  @override
  Future<void> updateCategory(ExpenseCategory category) async {
    final model = ExpenseCategoryModel.fromEntity(category);
    await HiveDatabaseService.categoriesBox.put(model.id, model);
  }

  @override
  Future<void> deleteCategory(String id) async {
    await HiveDatabaseService.categoriesBox.delete(id);
  }

  @override
  Future<List<ExpenseCategory>> getAllCategories() async {
    final models = HiveDatabaseService.categoriesBox.values.toList();

    return models.map((model) {
      return model.toEntity();
    }).toList();
  }
}
