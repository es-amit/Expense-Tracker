import 'package:equatable/equatable.dart';

import 'expense_category.dart';

/// Core business object — no Flutter or database dependencies.
class ExpenseEntity extends Equatable {
  const ExpenseEntity({
    required this.id,
    required this.merchantName,
    required this.amount,
    required this.category,
    required this.transactionDate,
    required this.createdAt,
    required this.updatedAt,
    this.note,
  });

  final String id;
  final String merchantName;
  final double amount;
  final ExpenseCategory category;
  final DateTime transactionDate;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;

  ExpenseEntity copyWith({
    String? id,
    String? merchantName,
    double? amount,
    ExpenseCategory? category,
    DateTime? transactionDate,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExpenseEntity(
      id: id ?? this.id,
      merchantName: merchantName ?? this.merchantName,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      transactionDate: transactionDate ?? this.transactionDate,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        merchantName,
        amount,
        category,
        transactionDate,
        note,
        createdAt,
        updatedAt,
      ];
}
