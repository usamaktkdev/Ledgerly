import 'package:hive/hive.dart';
import 'package:my_expenses/features/expense/domain/entities/expense_category.dart';
import 'package:my_expenses/features/expense/domain/entities/transaction_type.dart';

part 'expense_category_model.g.dart';

/// Hive database model for ExpenseCategory.
///
/// We use a separate model class for Hive to keep our domain entities pure.
/// This also contains mapping methods to convert between the Hive model and the Domain entity.
@HiveType(typeId: 0)
class ExpenseCategoryModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String iconName;

  @HiveField(3)
  final String colorHex;

  // We store the enum as a String in the database to avoid breaking changes if enum order changes.
  @HiveField(4)
  final String type;

  ExpenseCategoryModel({
    required this.id,
    required this.name,
    required this.iconName,
    required this.colorHex,
    required this.type,
  });

  /// Converts a pure domain entity into this Hive model.
  factory ExpenseCategoryModel.fromEntity(ExpenseCategory entity) {
    return ExpenseCategoryModel(
      id: entity.id,
      name: entity.name,
      iconName: entity.iconName,
      colorHex: entity.colorHex,
      type: entity.type.name, // e.g. "income" or "expense"
    );
  }

  /// Converts this Hive model back into a pure domain entity for the UI to use.
  ExpenseCategory toEntity() {
    return ExpenseCategory(
      id: id,
      name: name,
      iconName: iconName,
      colorHex: colorHex,
      type: TransactionType.values.firstWhere(
        (e) => e.name == type,
        orElse: () => TransactionType.expense, // Default fallback
      ),
    );
  }
}
