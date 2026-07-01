import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

class UpdateExpense implements UseCase<ExpenseEntity, UpdateExpenseParams> {
  const UpdateExpense(this._repository);

  final ExpenseRepository _repository;

  @override
  Future<Either<Failure, ExpenseEntity>> call(UpdateExpenseParams params) {
    return _repository.updateExpense(params.expense);
  }
}

class UpdateExpenseParams extends Equatable {
  const UpdateExpenseParams({required this.expense});

  final ExpenseEntity expense;

  @override
  List<Object?> get props => [expense];
}
