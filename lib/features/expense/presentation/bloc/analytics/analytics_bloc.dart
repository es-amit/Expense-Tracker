import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/generate_spending_insights.dart';
import '../../../domain/usecases/get_spending_analytics.dart';
import 'analytics_event.dart';
import 'analytics_state.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  AnalyticsBloc({
    required GetSpendingAnalytics getSpendingAnalytics,
    required GenerateSpendingInsights generateSpendingInsights,
  }) : _getSpendingAnalytics = getSpendingAnalytics,
       _generateSpendingInsights = generateSpendingInsights,
       super(AnalyticsState.initial()) {
    on<LoadAnalytics>(_onLoadAnalytics);
    on<GenerateInsightsEvent>(_onGenerateInsights);
  }

  final GetSpendingAnalytics _getSpendingAnalytics;
  final GenerateSpendingInsights _generateSpendingInsights;

  void _onLoadAnalytics(
    LoadAnalytics event,
    Emitter<AnalyticsState> emit,
  ) async {
    emit(
      state.copyWith(
        analyticsResponse: .loading(),
        selectedDuration: event.duration,
        customRange: event.customRange,
        clearInsightResponse: true,
      ),
    );

    final (DateTime, DateTime)? customRange = event.customRange == null
        ? null
        : (event.customRange!.start, event.customRange!.end);

    final result = await _getSpendingAnalytics(
      GetSpendingAnalyticsParams(
        duration: event.duration,
        customRange: customRange,
      ),
    );

    result.fold(
      (failure) =>
          emit(state.copyWith(analyticsResponse: .error(failure.message))),
      (analytics) =>
          emit(state.copyWith(analyticsResponse: .completed(analytics))),
    );
  }

  void _onGenerateInsights(
    GenerateInsightsEvent event,
    Emitter<AnalyticsState> emit,
  ) async {
    final expenses = state.analyticsResponse.data?.expenses ?? [];
    if (expenses.isEmpty) return;

    emit(state.copyWith(insightResponse: .loading()));

    final result = await _generateSpendingInsights(expenses);
    result.fold(
      (failure) =>
          emit(state.copyWith(insightResponse: .error(failure.message))),
      (insight) => emit(state.copyWith(insightResponse: .completed(insight))),
    );
  }
}
