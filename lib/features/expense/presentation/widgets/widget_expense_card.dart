import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/entities/expense_entity.dart';

/// Modern expense list card with a category-coloured left accent.
class WidgetExpenseCard extends StatelessWidget {
  const WidgetExpenseCard({
    super.key,
    required this.expense,
    required this.onEdit,
    required this.onDelete,
  });

  final ExpenseEntity expense;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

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

  static IconData categoryIcon(ExpenseCategory category) {
    switch (category) {
      case ExpenseCategory.food:
        return Icons.restaurant_rounded;
      case ExpenseCategory.shopping:
        return Icons.shopping_bag_rounded;
      case ExpenseCategory.travel:
        return Icons.flight_rounded;
      case ExpenseCategory.utilities:
        return Icons.bolt_rounded;
      case ExpenseCategory.entertainment:
        return Icons.movie_rounded;
      case ExpenseCategory.others:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color color = categoryColor(expense.category);
    final String amount =
        NumberFormat.currency(symbol: '\$', decimalDigits: 2)
            .format(expense.amount);
    final String date =
        DateFormat('MMM d, yyyy').format(expense.transactionDate);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xxs + 2,
      ),
      child: Material(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXLarge),
        child: InkWell(
          onTap: onEdit,
          borderRadius: BorderRadius.circular(AppSpacing.radiusXLarge),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusXLarge),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  // Coloured left accent bar
                  Container(
                    width: 4,
                    color: color,
                  ),
                  const SizedBox(width: AppSpacing.md),

                  // Category icon
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusMedium + 2),
                    ),
                    child: Icon(
                      categoryIcon(expense.category),
                      color: color,
                      size: AppSpacing.iconSizeMedium,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),

                  // Merchant + meta
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.sm + 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            expense.merchantName,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              _CategoryBadge(
                                  label: expense.category.displayName,
                                  color: color),
                              const SizedBox(width: AppSpacing.xs),
                              Flexible(
                                child: Text(
                                  date,
                                  style: theme.textTheme.bodySmall,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                          if (expense.note != null &&
                              expense.note!.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              expense.note!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontStyle: FontStyle.italic,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  // Amount + actions
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.sm),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          amount,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.expenseAccent,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _ActionIconButton(
                              icon: Icons.edit_rounded,
                              color: theme.colorScheme.primary,
                              onTap: onEdit,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            _ActionIconButton(
                              icon: Icons.delete_rounded,
                              color: AppColors.destructive,
                              onTap: onDelete,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSmall),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  const _ActionIconButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMedium),
        ),
        child: Icon(icon, size: 14, color: color),
      ),
    );
  }
}
