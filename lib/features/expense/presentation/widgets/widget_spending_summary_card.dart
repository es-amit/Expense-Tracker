import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/spending_analytics_entity.dart';

/// Gradient summary card at the top of the analytics screen — mirrors
/// [WidgetExpenseSummary] but adds a trend indicator vs. the previous period.
class WidgetSpendingSummaryCard extends StatelessWidget {
  const WidgetSpendingSummaryCard({super.key, required this.analytics});

  final SpendingAnalyticsEntity analytics;

  @override
  Widget build(BuildContext context) {
    final String totalFormatted = NumberFormat.currency(
      symbol: '\$',
      decimalDigits: 2,
    ).format(analytics.totalSpent);
    final double? change = analytics.percentageChangeVsPrevious;

    return Container(
      margin: const .fromLTRB(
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
          begin: .topLeft,
          end: .bottomRight,
        ),
        borderRadius: .circular(AppSpacing.radiusXLarge + 4),
        boxShadow: [
          BoxShadow(
            color: AppColors.homeSummaryGradientMiddle.withValues(alpha: 0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            AppStrings.totalSpending,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.white70,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            crossAxisAlignment: .end,
            children: [
              Text(
                totalFormatted,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              if (change != null) ...[
                const SizedBox(width: AppSpacing.sm),
                _TrendChip(change: change),
              ],
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              _StatChip(
                label: analytics.transactionCount == 1
                    ? AppStrings.transaction
                    : AppStrings.transactions,
                value: '${analytics.transactionCount}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrendChip extends StatelessWidget {
  const _TrendChip({required this.change});

  final double change;

  @override
  Widget build(BuildContext context) {
    final bool isUp = change >= 0;
    final Color tint = isUp
        ? AppColors.summaryExpenseTint
        : AppColors.summaryIncomeTint;

    return Container(
      margin: const .only(bottom: 6),
      padding: const .symmetric(horizontal: AppSpacing.xs, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: .circular(AppSpacing.radiusMedium),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          Icon(
            isUp ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded,
            size: 14,
            color: tint,
          ),
          Text(
            '${change.abs().toStringAsFixed(0)}%',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: tint,
              fontWeight: FontWeight.w700,
            ),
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
      padding: const .symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: .circular(AppSpacing.radiusLarge),
      ),
      child: Row(
        mainAxisSize: .min,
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
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.white70),
          ),
        ],
      ),
    );
  }
}
