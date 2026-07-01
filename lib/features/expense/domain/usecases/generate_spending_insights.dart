import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../entities/spending_insight_entity.dart';
import '../repositories/expense_ai_repository.dart';

/// Generates a short AI natural-language summary for a set of expenses.
class GenerateSpendingInsights
    extends UseCase<SpendingInsightEntity, List<ExpenseEntity>> {
  GenerateSpendingInsights(this._repository);

  final ExpenseAiRepository _repository;

  @override
  Future<Either<Failure, SpendingInsightEntity>> call(
    List<ExpenseEntity> params,
  ) {
    return _repository.generateInsights(params);
  }
}
