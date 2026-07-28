import 'package:flutter/material.dart';
import 'package:my_expenses/features/expense/domain/entities/expense_category.dart';
import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';
import 'package:my_expenses/features/expense/domain/repository/expense_repository_interface.dart';
import 'package:uuid/uuid.dart';

/// Provider responsible for managing Category data.
///
/// We extend ChangeNotifier so that any widget listening to this provider
/// will rebuild when we call notifyListeners().
class CategoryProvider extends ChangeNotifier {
  final ExpenseRepositoryInterface _repository;

  List<ExpenseCategory> _categories = [];
  bool _isLoading = false;

  CategoryProvider(this._repository) {
    // Automatically load categories when the provider is created
    loadCategories();
  }

  // --- Getters ---

  List<ExpenseCategory> get categories => _categories;
  bool get isLoading => _isLoading;

  /// Returns only categories that match the Income type.
  List<ExpenseCategory> get incomeCategories {
    return _categories
        .where((cat) => cat.type == TransactionType.income)
        .toList();
  }

  /// Returns only categories that match the Expense type.
  List<ExpenseCategory> get expenseCategories {
    return _categories
        .where((cat) => cat.type == TransactionType.expense)
        .toList();
  }

  // --- Methods ---

  /// Loads all categories from the repository (Hive database).
  Future<void> loadCategories() async {
    _isLoading = true;
    notifyListeners(); // Tell UI to show a loading spinner if needed

    try {
      _categories = await _repository.getAllCategories();

      // If no categories exist, we should probably add some default ones
      if (_categories.isEmpty) {
        await _addDefaultCategories();
        _categories = await _repository.getAllCategories();
      }
    } catch (e) {
      // In a real app, we might want to log this or show an error state
      debugPrint('Error loading categories: $e');
    } finally {
      _isLoading = false;
      notifyListeners(); // Tell UI that loading is done and data is ready
    }
  }

  Future<void> _addDefaultCategories() async {
    final defaultCategories = [
      ExpenseCategory(
        id: const Uuid().v4(),
        name: 'Salary',
        iconName: 'attach_money',
        colorHex: '#2E7D32', // Green
        type: TransactionType.income,
      ),
      ExpenseCategory(
        id: const Uuid().v4(),
        name: 'Food & Dining',
        iconName: 'restaurant',
        colorHex: '#E53935', // Red
        type: TransactionType.expense,
      ),
      ExpenseCategory(
        id: const Uuid().v4(),
        name: 'Transport',
        iconName: 'directions_car',
        colorHex: '#1E88E5', // Blue
        type: TransactionType.expense,
      ),
      ExpenseCategory(
        id: const Uuid().v4(),
        name: 'Shopping',
        iconName: 'shopping_bag',
        colorHex: '#8E24AA', // Purple
        type: TransactionType.expense,
      ),
    ];

    for (var cat in defaultCategories) {
      await _repository.addCategory(cat);
    }
  }
}
