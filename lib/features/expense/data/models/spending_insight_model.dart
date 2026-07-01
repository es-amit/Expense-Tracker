import 'package:expense_tracker/features/expense/domain/entities/spending_insight_entity.dart';

class SpendingInsightModel extends SpendingInsightEntity {
  const SpendingInsightModel({required super.summary, super.highlights});

  factory SpendingInsightModel.fromJson(Map<String, dynamic> json) {
    return SpendingInsightModel(
      summary: json['summary'] as String? ?? '',
      highlights:
          (json['highlights'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
              const [],
    );
  }
}
