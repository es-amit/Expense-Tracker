import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_durations.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/category_spending_entity.dart';
import '../../domain/entities/expense_category.dart';

/// Donut chart visualizing [CategorySpendingEntity.percentage] per category.
class WidgetCategoryPieChart extends StatelessWidget {
  const WidgetCategoryPieChart({super.key, required this.breakdown});

  final List<CategorySpendingEntity> breakdown;

  static Color categoryColor(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.food:
        return AppColors.categoryFood;
      case ExpenseCategory.shopping:
        return AppColors.categoryShopping;
      case ExpenseCategory.travel:
        return AppColors.categoryTravel;
      case ExpenseCategory.utilities:
        return AppColors.categoryUtilities;
      case ExpenseCategory.entertainment:
        return AppColors.categoryEntertainment;
      case ExpenseCategory.others:
        return AppColors.categoryOther;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (breakdown.isEmpty) {
      return SizedBox(
        height: 220,
        child: Center(
          child: Text(
            AppStrings.noAnalyticsData,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }

    return SizedBox(
      height: 220,
      child: PieChart(
        PieChartData(
          sectionsSpace: 2,
          centerSpaceRadius: 56,
          sections: breakdown.map((entry) {
            final Color color = categoryColor(entry.category);
            return PieChartSectionData(
              value: entry.totalAmount,
              color: color,
              radius: 48,
              title: '${entry.percentage.toStringAsFixed(0)}%',
              titleStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            );
          }).toList(),
        ),
        duration: AppDurations.normal,
        curve: Curves.easeInOut,
      ),
    );
  }
}

/// Category legend row (color dot + name + amount + percentage) shown below
/// the pie chart.
class WidgetCategoryBreakdownList extends StatelessWidget {
  const WidgetCategoryBreakdownList({super.key, required this.breakdown});

  final List<CategorySpendingEntity> breakdown;

  @override
  Widget build(BuildContext context) {
    if (breakdown.isEmpty) return const SizedBox.shrink();

    return Column(
      children: breakdown
          .map(
            (entry) => Padding(
              padding: const .symmetric(vertical: AppSpacing.xxs),
              child: Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: WidgetCategoryPieChart.categoryColor(
                        entry.category,
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      entry.category.displayName,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    '${entry.transactionCount} · ${entry.percentage.toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    '\$${entry.totalAmount.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}
