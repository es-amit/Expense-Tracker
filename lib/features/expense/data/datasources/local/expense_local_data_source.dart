import 'package:sqflite/sqflite.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../domain/entities/expense_entity.dart';
import '../../models/expense_model.dart';

abstract class ExpenseLocalDataSource {
  Future<List<ExpenseModel>> getExpenses({
    required int offset,
    required int limit,
  });

  Future<List<ExpenseModel>> getExpensesByDateRange({
    required DateTime start,
    required DateTime end,
  });

  Future<ExpenseModel> insertExpense(ExpenseEntity expense);

  Future<ExpenseModel> updateExpense(ExpenseEntity expense);

  Future<String> deleteExpense(String id);
}

class ExpenseLocalDataSourceImpl implements ExpenseLocalDataSource {
  const ExpenseLocalDataSourceImpl({required AppDatabase database})
    : _database = database;

  final AppDatabase _database;

  @override
  Future<List<ExpenseModel>> getExpenses({
    required int offset,
    required int limit,
  }) async {
    try {
      final Database db = await _database.database;
      final List<Map<String, dynamic>> rows = await db.query(
        AppDatabase.expensesTable,
        orderBy: 'transaction_date DESC',
        limit: limit,
        offset: offset,
      );
      return rows.map(ExpenseModel.fromMap).toList();
    } catch (e) {
      throw DatabaseQueryException(message: e.toString());
    }
  }

  @override
  Future<List<ExpenseModel>> getExpensesByDateRange({
    required DateTime start,
    required DateTime end,
  }) async {
    try {
      final Database db = await _database.database;
      final List<Map<String, dynamic>> rows = await db.query(
        AppDatabase.expensesTable,
        where: 'transaction_date >= ? AND transaction_date <= ?',
        whereArgs: [start.toIso8601String(), end.toIso8601String()],
        orderBy: 'transaction_date DESC',
      );
      return rows.map(ExpenseModel.fromMap).toList();
    } catch (e) {
      throw DatabaseQueryException(message: e.toString());
    }
  }

  @override
  Future<ExpenseModel> insertExpense(ExpenseEntity expense) async {
    try {
      final Database db = await _database.database;
      final ExpenseModel model = ExpenseModel.fromEntity(expense);
      final int rowsAffected = await db.insert(
        AppDatabase.expensesTable,
        model.toMap(),
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
      if (rowsAffected == 0) throw const DatabaseInsertException();
      return model;
    } on DatabaseInsertException {
      rethrow;
    } catch (e) {
      throw DatabaseInsertException(message: e.toString());
    }
  }

  @override
  Future<ExpenseModel> updateExpense(ExpenseEntity expense) async {
    try {
      final Database db = await _database.database;
      final ExpenseModel model = ExpenseModel.fromEntity(expense);
      final int rowsAffected = await db.update(
        AppDatabase.expensesTable,
        model.toMap(),
        where: 'id = ?',
        whereArgs: [expense.id],
      );
      if (rowsAffected == 0) throw const RecordNotFoundException();
      return model;
    } on RecordNotFoundException {
      rethrow;
    } catch (e) {
      throw DatabaseUpdateException(message: e.toString());
    }
  }

  @override
  Future<String> deleteExpense(String id) async {
    try {
      final Database db = await _database.database;
      final int rowsAffected = await db.delete(
        AppDatabase.expensesTable,
        where: 'id = ?',
        whereArgs: [id],
      );
      if (rowsAffected == 0) throw const RecordNotFoundException();
      return id;
    } on RecordNotFoundException {
      rethrow;
    } catch (e) {
      throw DatabaseDeleteException(message: e.toString());
    }
  }
}
