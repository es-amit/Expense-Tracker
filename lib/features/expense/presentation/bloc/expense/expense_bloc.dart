import 'dart:io';

import 'package:expense_tracker/features/expense/domain/entities/expense_entity.dart';
import 'package:expense_tracker/features/expense/domain/usecases/scan_receipt.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/add_expense.dart';
import '../../../domain/usecases/delete_expense.dart';
import '../../../domain/usecases/get_all_expenses.dart';
import '../../../domain/usecases/update_expense.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc({
    required GetAllExpenses getAllExpenses,
    required AddExpense addExpense,
    required UpdateExpense updateExpense,
    required DeleteExpense deleteExpense,
    required ScanReceipt scanReceipt,
  }) : _getAllExpenses = getAllExpenses,
       _addExpense = addExpense,
       _updateExpense = updateExpense,
       _deleteExpense = deleteExpense,
       _scanReceipt = scanReceipt,
       super(.initial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpenseEvent>(_onAddExpense);
    on<UpdateExpenseEvent>(_onUpdateExpense);
    on<DeleteExpenseEvent>(_onDeleteExpense);
    on<ScanReceiptImageEvent>(_onScanReceiptImageEvent);
    on<SelectFile>(_onSelectFile);
    on<RemoveFile>(_onRemoveFile);
  }

  final GetAllExpenses _getAllExpenses;
  final AddExpense _addExpense;
  final UpdateExpense _updateExpense;
  final DeleteExpense _deleteExpense;
  final ScanReceipt _scanReceipt;

  static const int _pageSize = 20;
  bool _hasMore = true;
  int _currentOffset = 0;

  bool get hasMore => _hasMore;

  List<ExpenseEntity> get existing => state.expensesResponse.data ?? [];

  void _onLoadExpenses(LoadExpenses event, Emitter<ExpenseState> emit) async {
    // check if there is already loading or item finished
    final status = state.expensesResponse.status;
    if (status == .loading || hasMore == false) {
      return;
    }

    final refresh = event.refresh;
    if (refresh) {
      emit(state.copyWith(expensesResponse: .loading()));
    } else {
      emit(state.copyWith(expensesResponse: .loading(existing)));
    }

    final result = await _getAllExpenses(
      GetExpensesParams(offset: _currentOffset, limit: _pageSize),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(expensesResponse: .error(failure.message, existing)),
      ),
      (expenses) {
        final merged = [...existing, ...expenses];
        _currentOffset = merged.length;
        _hasMore = expenses.length == _pageSize;
        emit(state.copyWith(expensesResponse: .completed(merged)));
      },
    );
  }

  void _onAddExpense(AddExpenseEvent event, Emitter<ExpenseState> emit) async {
    emit(state.copyWith(actionResponse: .loading()));

    final result = await _addExpense(AddExpenseParams(expense: event.expense));

    result.fold(
      (failure) =>
          emit(state.copyWith(actionResponse: .error(failure.message))),
      (added) {
        final updated = [added, ...existing];
        _currentOffset += 1;
        emit(
          state.copyWith(
            expensesResponse: .completed(updated),
            actionResponse: .completed(null),
          ),
        );
      },
    );
  }

  void _onUpdateExpense(
    UpdateExpenseEvent event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(actionResponse: .loading()));

    final result = await _updateExpense(
      UpdateExpenseParams(expense: event.expense),
    );

    result.fold(
      (failure) =>
          emit(state.copyWith(actionResponse: .error(failure.message))),
      (updated) {
        List<ExpenseEntity> expenses;
        if (existing.isEmpty) {
          expenses = [updated];
        } else {
          expenses = existing
              .map((e) => e.id == updated.id ? updated : e)
              .toList();
        }
        emit(
          state.copyWith(
            expensesResponse: .completed(expenses),
            actionResponse: .completed(null),
          ),
        );
      },
    );
  }

  void _onDeleteExpense(
    DeleteExpenseEvent event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(state.copyWith(actionResponse: .loading()));

    final result = await _deleteExpense(DeleteExpenseParams(id: event.id));

    result.fold(
      (failure) =>
          emit(state.copyWith(actionResponse: .error(failure.message))),
      (deletedId) {
        final list = existing.where((e) => e.id != deletedId).toList();
        _currentOffset -= 1;
        emit(
          state.copyWith(
            expensesResponse: .completed(list),
            actionResponse: .completed(null),
          ),
        );
      },
    );
  }

  void _onScanReceiptImageEvent(
    ScanReceiptImageEvent event,
    Emitter<ExpenseState> emit,
  ) async {
    final imageFile = state.selectedFile;
    if (imageFile == null) return;
    emit(state.copyWith(scannedReceipt: .loading()));
    final result = await _scanReceipt(File(imageFile.path));

    result.fold(
      (failure) =>
          emit(state.copyWith(scannedReceipt: .error(failure.message))),
      (extractData) =>
          emit(state.copyWith(scannedReceipt: .completed(extractData))),
    );
  }

  void _onSelectFile(SelectFile event, Emitter<ExpenseState> emit) {
    emit(state.copyWith(selectedFile: event.imageFile));
  }

  void _onRemoveFile(RemoveFile event, Emitter<ExpenseState> emit) {
    emit(state.copyWith(removeFile: true, clearActionResponse: true));
  }
}
