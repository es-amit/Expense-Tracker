import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/local/expense_local_data_source.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  const ExpenseRepositoryImpl({required ExpenseLocalDataSource dataSource})
    : _dataSource = dataSource;

  final ExpenseLocalDataSource _dataSource;

  @override
  Future<Either<Failure, List<ExpenseEntity>>> getExpenses({
    required int offset,
    required int limit,
  }) async {
    try {
      final expenses = await _dataSource.getExpenses(
        offset: offset,
        limit: limit,
      );
      return Right(expenses);
    } on DatabaseQueryException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, List<ExpenseEntity>>> getExpensesByDateRange({
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      final expenses = await _dataSource.getExpensesByDateRange(
        start: start,
        end: end,
      );
      return Right(expenses);
    } on DatabaseQueryException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, ExpenseEntity>> addExpense(
    ExpenseEntity expense,
  ) async {
    try {
      final model = await _dataSource.insertExpense(expense);
      return Right(model);
    } on DatabaseInsertException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, ExpenseEntity>> updateExpense(
    ExpenseEntity expense,
  ) async {
    try {
      final model = await _dataSource.updateExpense(expense);
      return Right(model);
    } on RecordNotFoundException catch (e) {
      return Left(RecordNotFoundFailure(message: e.message));
    } on DatabaseUpdateException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }

  @override
  Future<Either<Failure, String>> deleteExpense(String id) async {
    try {
      final deletedId = await _dataSource.deleteExpense(id);
      return Right(deletedId);
    } on RecordNotFoundException catch (e) {
      return Left(RecordNotFoundFailure(message: e.message));
    } on DatabaseDeleteException catch (e) {
      return Left(DatabaseFailure(message: e.message));
    }
  }
}
