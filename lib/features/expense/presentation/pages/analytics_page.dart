import 'package:expense_tracker/core/services/response/status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/widget_error.dart';
import '../../../../core/widgets/widget_loader.dart';
import '../../domain/entities/analytics_duration.dart';
import '../bloc/analytics/analytics_bloc.dart';
import '../bloc/analytics/analytics_event.dart';
import '../bloc/analytics/analytics_state.dart';
import '../widgets/widget_ai_insight_card.dart';
import '../widgets/widget_category_pie_chart.dart';
import '../widgets/widget_duration_selector.dart';
import '../widgets/widget_spending_summary_card.dart';

/// Analytics tab — duration-filtered pie chart breakdown + AI insight.
class AnalyticsPage extends StatefulWidget {
  const AnalyticsPage({super.key});

  @override
  State<AnalyticsPage> createState() => _AnalyticsPageState();
}

class _AnalyticsPageState extends State<AnalyticsPage> {
  late AnalyticsBloc analyticsBloc;

  @override
  void initState() {
    super.initState();
    analyticsBloc = context.read<AnalyticsBloc>();
    _getAnalytics(.thisMonth);
  }

  void _getAnalytics(
    AnalyticsDuration duration, {
    DateTimeRange<DateTime>? customRange,
  }) {
    analyticsBloc.add(
      LoadAnalytics(duration: duration, customRange: customRange),
    );
  }

  void _onCustomRequested() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: AppStrings.selectDateRange,
    );
    if (picked == null || !mounted) return;

    _getAnalytics(.custom, customRange: picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.expenseAnalytics),
        centerTitle: false,
      ),
      body: BlocBuilder<AnalyticsBloc, AnalyticsState>(
        builder: (context, state) {
          return Column(
            children: [
              const SizedBox(height: AppSpacing.sm),
              WidgetDurationSelector(
                selected: state.selectedDuration,
                onSelected: _getAnalytics,
                onCustomRequested: _onCustomRequested,
              ),
              const SizedBox(height: AppSpacing.sm),
              Expanded(child: _buildBody(context, state)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, AnalyticsState state) {
    final response = state.analyticsResponse;
    final status = response.status;
    final analytics = response.data;

    switch (status) {
      case null:
        return const WidgetLoader();

      case Status.loading:
        return const WidgetLoader();

      case Status.completed:
        if (analytics == null || analytics.expenses.isEmpty) {
          return Center(
            child: Text(
              AppStrings.noAnalyticsData,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          );
        }
        return RefreshIndicator.adaptive(
          onRefresh: () async => _getAnalytics(state.selectedDuration),
          child: ListView(
            padding: const .only(bottom: AppSpacing.xl),
            children: [
              WidgetSpendingSummaryCard(analytics: analytics),
              const SizedBox(height: AppSpacing.sm),
              WidgetAiInsightCard(
                insightResponse: state.insightResponse,
                onGenerateTap: _generateInsights,
              ),
              const SizedBox(height: AppSpacing.md),
              Padding(
                padding: const .symmetric(horizontal: AppSpacing.md),
                child: Text(
                  AppStrings.byCategory,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              WidgetCategoryPieChart(breakdown: analytics.categoryBreakdown),
              const SizedBox(height: AppSpacing.sm),
              Padding(
                padding: const .symmetric(horizontal: AppSpacing.md),
                child: WidgetCategoryBreakdownList(
                  breakdown: analytics.categoryBreakdown,
                ),
              ),
            ],
          ),
        );

      case Status.error:
        return WidgetError(
          error: response.message,
          onRetry: () => _getAnalytics(state.selectedDuration),
        );
    }
  }

  void _generateInsights() {
    analyticsBloc.add(const GenerateInsightsEvent());
  }
}
