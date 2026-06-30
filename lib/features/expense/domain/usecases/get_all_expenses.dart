import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

class GetAllExpenses implements UseCase<List<ExpenseEntity>, NoParams> {
  const GetAllExpenses(this._repository);

  final ExpenseRepository _repository;

  @override
  Future<Either<Failure, List<ExpenseEntity>>> call(NoParams params) {
    return _repository.getAllExpenses();
  }
}
