import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/analytics_duration.dart';
import '../entities/category_spending_entity.dart';
import '../entities/expense_category.dart';
import '../entities/expense_entity.dart';
import '../entities/spending_analytics_entity.dart';
import '../repositories/expense_repository.dart';

class GetSpendingAnalyticsParams extends Equatable {
  const GetSpendingAnalyticsParams({
    required this.duration,
    this.customRange,
  });

  final AnalyticsDuration duration;

  /// Required when [duration] is [AnalyticsDuration.custom].
  final (DateTime, DateTime)? customRange;

  @override
  List<Object?> get props => [duration, customRange];
}

/// Aggregates expenses within a resolved date range into category totals,
/// with a best-effort trend comparison against the previous equivalent period.
class GetSpendingAnalytics
    extends UseCase<SpendingAnalyticsEntity, GetSpendingAnalyticsParams> {
  GetSpendingAnalytics(this._repository);

  final ExpenseRepository _repository;

  @override
  Future<Either<Failure, SpendingAnalyticsEntity>> call(
    GetSpendingAnalyticsParams params,
  ) async {
    final (DateTime, DateTime) range = params.duration == .custom
        ? params.customRange!
        : params.duration.resolveRange();
    final (start, end) = range;

    final currentResult = await _repository.getExpensesByDateRange(
      start: start,
      end: end,
    );

    return currentResult.fold(
      (failure) => Future.value(Left(failure)),
      (expenses) => _withTrend(expenses, start, end, params.duration),
    );
  }

  Future<Either<Failure, SpendingAnalyticsEntity>> _withTrend(
    List<ExpenseEntity> expenses,
    DateTime start,
    DateTime end,
    AnalyticsDuration duration,
  ) async {
    final SpendingAnalyticsEntity analytics = _aggregate(expenses, start, end);

    final (DateTime, DateTime)? previousRange = duration.resolvePreviousRange();
    if (previousRange == null) return Right(analytics);

    final (prevStart, prevEnd) = previousRange;
    final previousResult = await _repository.getExpensesByDateRange(
      start: prevStart,
      end: prevEnd,
    );

    return previousResult.fold(
      // Trend is a nice-to-have; ignore failure rather than fail the whole load.
      (_) => Right(analytics),
      (previousExpenses) {
        final double previousTotal = previousExpenses.fold(
          0,
          (sum, e) => sum + e.amount,
        );
        return Right(
          SpendingAnalyticsEntity(
            totalSpent: analytics.totalSpent,
            transactionCount: analytics.transactionCount,
            categoryBreakdown: analytics.categoryBreakdown,
            rangeStart: analytics.rangeStart,
            rangeEnd: analytics.rangeEnd,
            expenses: analytics.expenses,
            previousPeriodTotal: previousTotal,
          ),
        );
      },
    );
  }

  SpendingAnalyticsEntity _aggregate(
    List<ExpenseEntity> expenses,
    DateTime start,
    DateTime end,
  ) {
    final double total = expenses.fold(0, (sum, e) => sum + e.amount);

    final Map<ExpenseCategory, List<ExpenseEntity>> grouped = {};
    for (final expense in expenses) {
      grouped.putIfAbsent(expense.category, () => []).add(expense);
    }

    final List<CategorySpendingEntity> breakdown = grouped.entries
        .map((entry) {
          final double categoryTotal = entry.value.fold(
            0,
            (sum, e) => sum + e.amount,
          );
          return CategorySpendingEntity(
            category: entry.key,
            totalAmount: categoryTotal,
            transactionCount: entry.value.length,
            percentage: total == 0 ? 0 : (categoryTotal / total) * 100,
          );
        })
        .toList()
      ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    return SpendingAnalyticsEntity(
      totalSpent: total,
      transactionCount: expenses.length,
      categoryBreakdown: breakdown,
      rangeStart: start,
      rangeEnd: end,
      expenses: expenses,
    );
  }
}
