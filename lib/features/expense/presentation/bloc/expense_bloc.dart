import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/add_expense.dart';
import '../../domain/usecases/delete_expense.dart';
import '../../domain/usecases/get_all_expenses.dart';
import '../../domain/usecases/update_expense.dart';
import 'expense_event.dart';
import 'expense_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  ExpenseBloc({
    required GetAllExpenses getAllExpenses,
    required AddExpense addExpense,
    required UpdateExpense updateExpense,
    required DeleteExpense deleteExpense,
  }) : _getAllExpenses = getAllExpenses,
       _addExpense = addExpense,
       _updateExpense = updateExpense,
       _deleteExpense = deleteExpense,
       super(.initial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpenseEvent>(_onAddExpense);
    on<UpdateExpenseEvent>(_onUpdateExpense);
    on<DeleteExpenseEvent>(_onDeleteExpense);
  }

  final GetAllExpenses _getAllExpenses;
  final AddExpense _addExpense;
  final UpdateExpense _updateExpense;
  final DeleteExpense _deleteExpense;

  void _onLoadExpenses(LoadExpenses event, Emitter<ExpenseState> emit) async {
    emit(
      state.copyWith(expensesResponse: .loading(), clearActionResponse: true),
    );
    final result = await _getAllExpenses(NoParams());
    result.fold(
      (failure) =>
          emit(state.copyWith(expensesResponse: .error(failure.message))),
      (expenses) =>
          emit(state.copyWith(expensesResponse: .completed(expenses))),
    );
  }

  void _onAddExpense(AddExpenseEvent event, Emitter<ExpenseState> emit) async {
    emit(state.copyWith(actionResponse: .loading()));
    final result = await _addExpense(AddExpenseParams(expense: event.expense));
    result.fold(
      (failure) =>
          emit(state.copyWith(actionResponse: .error(failure.message))),
      (added) {
        final updated = [added, ...?state.expensesResponse.data];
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
        final list =
            state.expensesResponse.data
                ?.map((e) => e.id == updated.id ? updated : e)
                .toList() ??
            [updated];
        emit(
          state.copyWith(
            expensesResponse: .completed(list),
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
        final list =
            state.expensesResponse.data
                ?.where((e) => e.id != deletedId)
                .toList() ??
            [];
        emit(
          state.copyWith(
            expensesResponse: .completed(list),
            actionResponse: .completed(null),
          ),
        );
      },
    );
  }
}
