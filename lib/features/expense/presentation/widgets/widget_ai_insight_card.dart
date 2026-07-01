import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/services/response/api_response.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../domain/entities/spending_insight_entity.dart';

/// Card showing the AI-generated natural-language spending insight.
/// Generation is manual — a button — rather than automatic on every load,
/// so browsing durations doesn't burn through the AI provider's free quota.
class WidgetAiInsightCard extends StatelessWidget {
  const WidgetAiInsightCard({
    super.key,
    required this.insightResponse,
    required this.onGenerateTap,
  });

  final ApiResponse<SpendingInsightEntity>? insightResponse;
  final VoidCallback onGenerateTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const .symmetric(horizontal: AppSpacing.md),
      padding: const .all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: .circular(AppSpacing.radiusLarge),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                size: 18,
                color: colorScheme.primary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                AppStrings.aiInsights,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildBody(context),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final response = insightResponse;

    if (response == null) {
      return CustomButton(
        onPressed: onGenerateTap,
        child: const Text(AppStrings.generateInsights),
      );
    }

    switch (response.status) {
      case .loading:
        return Text(
          AppStrings.generatingInsights,
          style: Theme.of(context).textTheme.bodyMedium,
        );
      case .error:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              response.message ?? AppStrings.somethingWentWrong,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            CustomButton(
              onPressed: onGenerateTap,
              child: const Text(AppStrings.retry),
            ),
          ],
        );

      case .completed:
      case null:
        final SpendingInsightEntity? insight = response.data;
        if (insight == null) {
          return CustomButton(
            onPressed: onGenerateTap,
            child: const Text(AppStrings.generateInsights),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              insight.summary,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            for (final highlight in insight.highlights)
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xxs),
                child: Text(
                  '• $highlight',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: AppSpacing.xs),
            CustomButton(
              onPressed: onGenerateTap,
              child: const Text(AppStrings.regenerate),
            ),
          ],
        );
    }
  }
}
