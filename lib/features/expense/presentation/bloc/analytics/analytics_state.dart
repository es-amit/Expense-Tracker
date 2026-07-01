import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart' show DateTimeRange;

import '../../../../../core/services/response/api_response.dart';
import '../../../domain/entities/analytics_duration.dart';
import '../../../domain/entities/spending_analytics_entity.dart';
import '../../../domain/entities/spending_insight_entity.dart';

class AnalyticsState extends Equatable {
  const AnalyticsState({
    required this.selectedDuration,
    required this.analyticsResponse,
    this.customRange,
    this.insightResponse,
  });

  final AnalyticsDuration selectedDuration;
  final DateTimeRange? customRange;
  final ApiResponse<SpendingAnalyticsEntity> analyticsResponse;
  final ApiResponse<SpendingInsightEntity>? insightResponse;

  AnalyticsState.initial()
    : selectedDuration = AnalyticsDuration.thisMonth,
      customRange = null,
      analyticsResponse = ApiResponse.completed(null),
      insightResponse = null;

  AnalyticsState copyWith({
    AnalyticsDuration? selectedDuration,
    DateTimeRange? customRange,
    ApiResponse<SpendingAnalyticsEntity>? analyticsResponse,
    ApiResponse<SpendingInsightEntity>? insightResponse,
    bool clearInsightResponse = false,
  }) {
    return AnalyticsState(
      selectedDuration: selectedDuration ?? this.selectedDuration,
      customRange: customRange ?? this.customRange,
      analyticsResponse: analyticsResponse ?? this.analyticsResponse,
      insightResponse: clearInsightResponse
          ? null
          : insightResponse ?? this.insightResponse,
    );
  }

  @override
  List<Object?> get props => [
    selectedDuration,
    customRange,
    analyticsResponse,
    insightResponse,
  ];
}
