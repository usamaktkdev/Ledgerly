import 'package:hive/hive.dart';
import 'package:my_expenses/features/expense/data/models/expense_category_model.dart';
import 'package:my_expenses/features/expense/domain/entities/expense.dart';

part 'expense_model.g.dart';

/// Hive database model for Expense.
@HiveType(typeId: 1)
class ExpenseModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double amount;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final ExpenseCategoryModel category;

  @HiveField(5)
  final String? notes;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.notes,
  });

  /// Converts a pure domain entity into this Hive model.
  factory ExpenseModel.fromEntity(Expense entity) {
    return ExpenseModel(
      id: entity.id,
      title: entity.title,
      amount: entity.amount,
      date: entity.date,
      category: ExpenseCategoryModel.fromEntity(entity.category),
      notes: entity.notes,
    );
  }

  /// Converts this Hive model back into a pure domain entity.
  Expense toEntity() {
    return Expense(
      id: id,
      title: title,
      amount: amount,
      date: date,
      category: category.toEntity(),
      notes: notes,
    );
  }
}
