import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';

/// Represents a Category that a user can assign to a transaction.
///
/// We keep this class pure (no Hive annotations) to maintain Clean Architecture.
/// This means this class is completely independent of the database we use.
class ExpenseCategory {
  final String id;
  final String name;
  final String
  iconName; // Name of the Material icon to display (as string for simple storage)
  final String colorHex; // Hex string for the color (e.g. #FF0000)
  final TransactionType type;

  const ExpenseCategory({
    required this.id,
    required this.name,
    required this.iconName,
    required this.colorHex,
    required this.type,
  });
}
