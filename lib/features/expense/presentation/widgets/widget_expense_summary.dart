import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/expense_entity.dart';

/// Header card showing the total amount spent across all expenses.
class WidgetExpenseSummary extends StatelessWidget {
  const WidgetExpenseSummary({super.key, required this.expenses});

  final List<ExpenseEntity> expenses;

  double get _total =>
      expenses.fold(0, (sum, e) => sum + e.amount);

  @override
  Widget build(BuildContext context) {
    final String formatted =
        NumberFormat.currency(symbol: '\$', decimalDigits: 2).format(_total);

    return Container(
      margin: const EdgeInsets.all(AppSpacing.md),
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
        borderRadius: BorderRadius.circular(AppSpacing.radiusXLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.totalSpent,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.white70,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            formatted,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${expenses.length} transaction${expenses.length == 1 ? '' : 's'}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.white70,
                ),
          ),
        ],
      ),
    );
  }
}
