import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

class GetAllExpenses implements UseCase<List<ExpenseEntity>, GetExpensesParams> {
  const GetAllExpenses(this._repository);

  final ExpenseRepository _repository;

  @override
  Future<Either<Failure, List<ExpenseEntity>>> call(GetExpensesParams params) {
    return _repository.getExpenses(
      offset: params.offset,
      limit: params.limit,
    );
  }
}

class GetExpensesParams extends Equatable {
  const GetExpensesParams({required this.offset, required this.limit});

  final int offset;
  final int limit;

  @override
  List<Object?> get props => [offset, limit];
}
