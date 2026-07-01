import 'package:equatable/equatable.dart';

/// AI-generated natural-language summary of a set of expenses.
class SpendingInsightEntity extends Equatable {
  const SpendingInsightEntity({
    required this.summary,
    this.highlights = const [],
  });

  final String summary;
  final List<String> highlights;

  @override
  List<Object?> get props => [summary, highlights];
}
