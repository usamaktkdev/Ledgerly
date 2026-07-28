import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/domain/entities/expense_category.dart';

/// The contract for our data layer.
///
/// By defining an interface in the domain layer, our business logic (Providers)
/// doesn't need to know anything about Hive or how data is stored.
/// It only knows that these methods exist.
abstract class ExpenseRepositoryInterface {
  // Expenses
  Future<void> addExpense(Expense expense);
  Future<void> updateExpense(Expense expense);
  Future<void> deleteExpense(String id);
  Future<List<Expense>> getAllExpenses();

  // Categories
  Future<void> addCategory(ExpenseCategory category);
  Future<void> updateCategory(ExpenseCategory category);
  Future<void> deleteCategory(String id);
  Future<List<ExpenseCategory>> getAllCategories();
}
