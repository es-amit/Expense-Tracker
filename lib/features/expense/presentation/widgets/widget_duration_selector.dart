import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../domain/entities/analytics_duration.dart';

/// Horizontal row of chips for picking the analytics [AnalyticsDuration].
/// Tapping "Custom" opens a date-range picker via [onCustomRequested].
class WidgetDurationSelector extends StatelessWidget {
  const WidgetDurationSelector({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.onCustomRequested,
  });

  final AnalyticsDuration selected;
  final ValueChanged<AnalyticsDuration> onSelected;
  final VoidCallback onCustomRequested;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: .horizontal,
        padding: const .symmetric(horizontal: AppSpacing.screenPadding),
        itemCount: AnalyticsDuration.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.xs),
        itemBuilder: (context, index) {
          final AnalyticsDuration duration = AnalyticsDuration.values[index];
          final bool isSelected = duration == selected;

          return GestureDetector(
            onTap: () {
              if (duration == .custom) {
                onCustomRequested();
              } else {
                onSelected(duration);
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const .symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.surfaceContainerHighest,
                borderRadius: .circular(AppSpacing.radiusRound),
              ),
              alignment: Alignment.center,
              child: Text(
                duration.displayName,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: isSelected
                      ? colorScheme.onPrimary
                      : colorScheme.onSurfaceVariant,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
