import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';

/// Displayed on the expense list page when there are no expenses.
class WidgetEmptyExpenses extends StatelessWidget {
  const WidgetEmptyExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: AppSpacing.iconSizeXLarge * 2,
            color: AppColors.grey400,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            AppStrings.noExpensesYet,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.grey,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            AppStrings.noExpensesSubtitle,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.grey400,
                ),
          ),
        ],
      ),
    );
  }
}
