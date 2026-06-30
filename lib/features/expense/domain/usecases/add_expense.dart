import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

class AddExpense implements UseCase<ExpenseEntity, AddExpenseParams> {
  const AddExpense(this._repository);

  final ExpenseRepository _repository;

  @override
  Future<Either<Failure, ExpenseEntity>> call(AddExpenseParams params) {
    return _repository.addExpense(params.expense);
  }
}

class AddExpenseParams extends Equatable {
  const AddExpenseParams({required this.expense});

  final ExpenseEntity expense;

  @override
  List<Object?> get props => [expense];
}
