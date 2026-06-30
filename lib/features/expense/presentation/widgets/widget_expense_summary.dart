import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/expense_entity.dart';

/// Gradient summary card shown at the top of the expense list.
class WidgetExpenseSummary extends StatelessWidget {
  const WidgetExpenseSummary({super.key, required this.expenses});

  final List<ExpenseEntity> expenses;

  double get _total => expenses.fold(0, (sum, e) => sum + e.amount);

  double get _thisMonthTotal {
    final now = DateTime.now();
    return expenses
        .where((e) =>
            e.transactionDate.month == now.month &&
            e.transactionDate.year == now.year)
        .fold(0, (sum, e) => sum + e.amount);
  }

  @override
  Widget build(BuildContext context) {
    final String totalFormatted =
        NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(_total);
    final String monthFormatted =
        NumberFormat.currency(symbol: '\$', decimalDigits: 2)
            .format(_thisMonthTotal);
    final int count = expenses.length;

    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xs,
      ),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.homeSummaryGradientStart,
            AppColors.homeSummaryGradientMiddle,
            AppColors.homeSummaryGradientEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusXLarge + 4),
        boxShadow: [
          BoxShadow(
            color: AppColors.homeSummaryGradientMiddle.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.totalSpent,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.white70,
                  letterSpacing: 0.8,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            totalFormatted,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _StatChip(
                label: 'This month',
                value: monthFormatted,
              ),
              const SizedBox(width: AppSpacing.sm),
              _StatChip(
                label: count == 1
                    ? AppStrings.transaction
                    : AppStrings.transactions,
                value: '$count',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.white70,
                ),
          ),
        ],
      ),
    );
  }
}
