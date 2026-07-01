import 'package:equatable/equatable.dart';

import 'expense_category.dart';

/// Aggregated spending total for a single [ExpenseCategory] within a period.
class CategorySpendingEntity extends Equatable {
  const CategorySpendingEntity({
    required this.category,
    required this.totalAmount,
    required this.transactionCount,
    required this.percentage,
  });

  final ExpenseCategory category;
  final double totalAmount;
  final int transactionCount;

  /// Share of the period's total spend, expressed 0-100.
  final double percentage;

  @override
  List<Object?> get props => [
        category,
        totalAmount,
        transactionCount,
        percentage,
      ];
}
