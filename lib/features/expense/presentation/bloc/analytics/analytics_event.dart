import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart' show DateTimeRange;

import '../../../domain/entities/analytics_duration.dart';

abstract class AnalyticsEvent extends Equatable {
  const AnalyticsEvent();

  @override
  List<Object?> get props => [];
}

class LoadAnalytics extends AnalyticsEvent {
  const LoadAnalytics({required this.duration, this.customRange});

  final AnalyticsDuration duration;

  /// Required when [duration] is [AnalyticsDuration.custom].
  final DateTimeRange? customRange;

  @override
  List<Object?> get props => [duration, customRange];
}

/// Triggered by the user tapping "Generate Insights" — kept manual (rather
/// than automatic on every load) to conserve the Gemini free-tier quota.
class GenerateInsightsEvent extends AnalyticsEvent {
  const GenerateInsightsEvent();
}
