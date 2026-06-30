import 'package:equatable/equatable.dart';

import '../../../../core/services/response/api_response.dart';
import '../../domain/entities/expense_entity.dart';

class ExpenseState extends Equatable {
  final ApiResponse<List<ExpenseEntity>> expensesResponse;
  final ApiResponse<void>? actionResponse;

  const ExpenseState({required this.expensesResponse, this.actionResponse});

  ExpenseState.initial()
    : expensesResponse = .completed(null),
      actionResponse = null;

  ExpenseState copyWith({
    ApiResponse<List<ExpenseEntity>>? expensesResponse,
    ApiResponse<void>? actionResponse,
    bool clearActionResponse = false,
  }) {
    return ExpenseState(
      expensesResponse: expensesResponse ?? this.expensesResponse,
      actionResponse: clearActionResponse
          ? null
          : actionResponse ?? this.actionResponse,
    );
  }

  @override
  List<Object?> get props => [expensesResponse, actionResponse];
}
