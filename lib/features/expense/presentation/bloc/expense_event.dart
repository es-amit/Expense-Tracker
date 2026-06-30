import 'package:equatable/equatable.dart';

import '../../domain/entities/expense_entity.dart';

abstract class ExpenseEvent extends Equatable {
  const ExpenseEvent();

  @override
  List<Object?> get props => [];
}

class LoadExpenses extends ExpenseEvent {
  final bool refresh;
  const LoadExpenses({this.refresh = false});
}

class AddExpenseEvent extends ExpenseEvent {
  const AddExpenseEvent({required this.expense});

  final ExpenseEntity expense;

  @override
  List<Object?> get props => [expense];
}

class UpdateExpenseEvent extends ExpenseEvent {
  const UpdateExpenseEvent({required this.expense});

  final ExpenseEntity expense;

  @override
  List<Object?> get props => [expense];
}

class DeleteExpenseEvent extends ExpenseEvent {
  const DeleteExpenseEvent({required this.id});

  final String id;

  @override
  List<Object?> get props => [id];
}
