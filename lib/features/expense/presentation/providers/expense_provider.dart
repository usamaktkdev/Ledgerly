import 'package:flutter/material.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';
import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';
import 'package:my_expenses/features/expense/domain/repository/expense_repository_interface.dart';

/// Provider responsible for managing Expenses and calculating statistics.
class ExpenseProvider extends ChangeNotifier {
  final ExpenseRepositoryInterface _repository;

  List<Expense> _expenses = [];
  bool _isLoading = false;
  String? _errorMessage;

  ExpenseProvider(this._repository) {
    loadExpenses();
  }

  // --- Getters ---
  List<Expense> get expenses => _expenses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Sorts expenses by date, newest first.
  List<Expense> get recentExpenses {
    final sorted = List<Expense>.from(_expenses);
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted;
  }

  // --- Statistics ---

  /// Calculates total balance (Total Income - Total Expense)
  double get totalBalance {
    return totalIncome - totalExpense;
  }

  /// Calculates total money coming in
  double get totalIncome {
    double total = 0;
    for (var expense in _expenses) {
      if (expense.category.type == TransactionType.income) {
        total += expense.amount;
      }
    }
    return total;
  }

  /// Calculates total money going out
  double get totalExpense {
    double total = 0;
    for (var expense in _expenses) {
      if (expense.category.type == TransactionType.expense) {
        total += expense.amount;
      }
    }
    return total;
  }

  // --- Methods ---

  Future<void> loadExpenses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _repository.getAllExpenses();
    } catch (e) {
      _errorMessage = 'Failed to load expenses. Please try again.';
      debugPrint('Error loading expenses: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addExpense(Expense expense) async {
    try {
      await _repository.addExpense(expense);
      // We could just add it to the list, but reloading ensures we are
      // perfectly in sync with the database.
      await loadExpenses();
    } catch (e) {
      _errorMessage = 'Failed to add expense.';
      debugPrint('Error adding expense: $e');
      notifyListeners();
    }
  }

  Future<void> deleteExpense(String id) async {
    try {
      await _repository.deleteExpense(id);
      await loadExpenses();
    } catch (e) {
      _errorMessage = 'Failed to delete expense.';
      notifyListeners();
    }
  }
}
