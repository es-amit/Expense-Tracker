import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/expense_entity.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, List<ExpenseEntity>>> getExpenses({
    required int offset,
    required int limit,
  });

  Future<Either<Failure, List<ExpenseEntity>>> getExpensesByDateRange({
    required DateTime start,
    required DateTime end,
  });

  Future<Either<Failure, ExpenseEntity>> addExpense(ExpenseEntity expense);

  Future<Either<Failure, ExpenseEntity>> updateExpense(ExpenseEntity expense);

  Future<Either<Failure, String>> deleteExpense(String id);
}
