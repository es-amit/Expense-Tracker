import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/expense_repository.dart';

class DeleteExpense implements UseCase<String, DeleteExpenseParams> {
  const DeleteExpense(this._repository);

  final ExpenseRepository _repository;

  @override
  Future<Either<Failure, String>> call(DeleteExpenseParams params) {
    return _repository.deleteExpense(params.id);
  }
}

class DeleteExpenseParams extends Equatable {
  const DeleteExpenseParams({required this.id});

  final String id;

  @override
  List<Object?> get props => [id];
}
