/// Selectable time window for the spending analytics screen.
enum AnalyticsDuration { today, thisWeek, thisMonth, thisYear, custom }

extension AnalyticsDurationExtension on AnalyticsDuration {
  String get displayName {
    switch (this) {
      case AnalyticsDuration.today:
        return 'Today';
      case AnalyticsDuration.thisWeek:
        return 'This Week';
      case AnalyticsDuration.thisMonth:
        return 'This Month';
      case AnalyticsDuration.thisYear:
        return 'This Year';
      case AnalyticsDuration.custom:
        return 'Custom';
    }
  }

  /// Resolves the current `(start, end)` range for this duration.
  /// Not valid for [AnalyticsDuration.custom] — callers must supply their
  /// own range in that case.
  (DateTime, DateTime) resolveRange() {
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    final DateTime endOfToday = today
        .add(const Duration(days: 1))
        .subtract(const Duration(microseconds: 1));

    switch (this) {
      case AnalyticsDuration.today:
        return (today, endOfToday);
      case AnalyticsDuration.thisWeek:
        final DateTime startOfWeek = today.subtract(
          Duration(days: today.weekday - 1),
        );
        return (startOfWeek, endOfToday);
      case AnalyticsDuration.thisMonth:
        final DateTime startOfMonth = DateTime(now.year, now.month, 1);
        return (startOfMonth, endOfToday);
      case AnalyticsDuration.thisYear:
        final DateTime startOfYear = DateTime(now.year, 1, 1);
        return (startOfYear, endOfToday);
      case AnalyticsDuration.custom:
        return (today, endOfToday);
    }
  }

  /// Resolves the equivalent previous period's `(start, end)` range, used to
  /// compute a trend comparison. Returns null for [AnalyticsDuration.custom],
  /// since there's no well-defined "previous" range for an arbitrary span.
  (DateTime, DateTime)? resolvePreviousRange() {
    final (start, end) = resolveRange();
    final Duration span = end.difference(start);

    switch (this) {
      case AnalyticsDuration.today:
      case AnalyticsDuration.thisWeek:
        final DateTime previousEnd = start.subtract(
          const Duration(microseconds: 1),
        );
        final DateTime previousStart = previousEnd.subtract(span);
        return (previousStart, previousEnd);
      case AnalyticsDuration.thisMonth:
        final DateTime previousMonthStart = DateTime(start.year, start.month - 1, 1);
        final DateTime previousMonthEnd = start.subtract(
          const Duration(microseconds: 1),
        );
        return (previousMonthStart, previousMonthEnd);
      case AnalyticsDuration.thisYear:
        final DateTime previousYearStart = DateTime(start.year - 1, 1, 1);
        final DateTime previousYearEnd = start.subtract(
          const Duration(microseconds: 1),
        );
        return (previousYearStart, previousYearEnd);
      case AnalyticsDuration.custom:
        return null;
    }
  }
}
