import 'package:my_expenses/features/expense/domain/entities/expense_category.dart';

/// Represents a single transaction (income or expense) made by the user.
///
/// We keep this class pure (no Hive annotations) to maintain Clean Architecture.
class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;
  final String? notes; // Optional notes for the transaction

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.notes,
  });
}
