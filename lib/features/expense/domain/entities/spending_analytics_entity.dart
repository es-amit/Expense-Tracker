import 'package:equatable/equatable.dart';

import 'category_spending_entity.dart';
import 'expense_entity.dart';

/// Aggregated spending analytics for a resolved date range.
class SpendingAnalyticsEntity extends Equatable {
  const SpendingAnalyticsEntity({
    required this.totalSpent,
    required this.transactionCount,
    required this.categoryBreakdown,
    required this.rangeStart,
    required this.rangeEnd,
    required this.expenses,
    this.previousPeriodTotal,
  });

  final double totalSpent;
  final int transactionCount;

  /// Sorted descending by [CategorySpendingEntity.totalAmount].
  final List<CategorySpendingEntity> categoryBreakdown;
  final DateTime rangeStart;
  final DateTime rangeEnd;

  /// Raw expenses within the range — reused to power AI-generated insights
  /// without a second database round-trip.
  final List<ExpenseEntity> expenses;

  /// Total spend for the equivalent previous period, used for trend
  /// comparison. Null when not computed (e.g. for a custom range).
  final double? previousPeriodTotal;

  /// Percentage change vs. [previousPeriodTotal]. Null when there is no
  /// previous-period total to compare against.
  double? get percentageChangeVsPrevious {
    final double? previous = previousPeriodTotal;
    if (previous == null || previous == 0) return null;
    return ((totalSpent - previous) / previous) * 100;
  }

  @override
  List<Object?> get props => [
        totalSpent,
        transactionCount,
        categoryBreakdown,
        rangeStart,
        rangeEnd,
        expenses,
        previousPeriodTotal,
      ];
}
