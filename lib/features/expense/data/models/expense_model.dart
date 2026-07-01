import '../../domain/entities/expense_category.dart';
import '../../domain/entities/expense_entity.dart';

/// Data-layer representation of an expense — maps to/from SQLite rows.
class ExpenseModel extends ExpenseEntity {
  const ExpenseModel({
    required super.id,
    required super.merchantName,
    required super.amount,
    required super.category,
    required super.transactionDate,
    required super.createdAt,
    required super.updatedAt,
    super.note,
  });

  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'] as String,
      merchantName: map['merchant_name'] as String,
      amount: (map['amount'] as num).toDouble(),
      category: ExpenseCategoryExtension.fromValue(map['category'] as String),
      transactionDate: DateTime.parse(map['transaction_date'] as String),
      note: map['note'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  factory ExpenseModel.fromEntity(ExpenseEntity entity) {
    return ExpenseModel(
      id: entity.id,
      merchantName: entity.merchantName,
      amount: entity.amount,
      category: entity.category,
      transactionDate: entity.transactionDate,
      note: entity.note,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'merchant_name': merchantName,
      'amount': amount,
      'category': category.value,
      'transaction_date': transactionDate.toIso8601String(),
      'note': note,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
