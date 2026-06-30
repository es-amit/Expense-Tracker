import 'package:expense_tracker/core/utils/app_helper.dart';
import 'package:expense_tracker/core/widgets/loading_view.dart';
import 'package:expense_tracker/core/widgets/widget_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../domain/entities/expense_entity.dart';
import '../bloc/expense_bloc.dart';
import '../bloc/expense_event.dart';
import '../bloc/expense_state.dart';
import '../widgets/widget_empty_expenses.dart';
import '../widgets/widget_expense_card.dart';
import '../widgets/widget_expense_summary.dart';

/// Main screen displaying the expense list and total summary.
class ExpenseListPage extends StatefulWidget {
  const ExpenseListPage({super.key});

  @override
  State<ExpenseListPage> createState() => _ExpenseListPageState();
}

class _ExpenseListPageState extends State<ExpenseListPage> {
  @override
  void initState() {
    super.initState();
    _getExpenses(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.expenses),
        centerTitle: false,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.expenseForm),
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<ExpenseBloc, ExpenseState>(
        listenWhen: (p, c) {
          final pActionResponse = p.actionResponse?.status;
          final cActionResponse = c.actionResponse?.status;
          return pActionResponse != cActionResponse;
        },
        listener: (context, state) {
          final actionResponse = state.actionResponse;
          final status = actionResponse?.status;
          switch (status) {
            case null:
              LoadingView.instance().hide();
              break;

            case .loading:
              LoadingView.instance().show(context: context);
              break;

            case .completed:
              LoadingView.instance().hide();
              AppHelper.showSnackBar(context, AppStrings.expenseDeleted);
              break;

            case .error:
              LoadingView.instance().hide();
              final message = actionResponse?.message;
              AppHelper.showSnackBar(context, message);
              break;
          }
        },
        buildWhen: (p, c) {
          final pExpenses = p.expensesResponse;
          final cExpenses = c.expensesResponse;
          return pExpenses != cExpenses;
        },
        builder: (context, state) {
          final response = state.expensesResponse;
          final status = response.status;

          switch (status) {
            case null:
              return const WidgetLoader();

            case .loading:
              return const WidgetLoader();

            case .error:
              final message = response.message;
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      message ?? AppStrings.loadExpensesError,
                      textAlign: .center,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () => _getExpenses(context),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );

            case .completed:
              final expenses = response.data ?? [];
              if (expenses.isEmpty) {
                return const WidgetEmptyExpenses();
              }
              return RefreshIndicator(
                onRefresh: () async => _getExpenses(context),
                child: Column(
                  children: [
                    WidgetExpenseSummary(expenses: expenses),
                    Expanded(
                      child: ListView.builder(
                        itemCount: expenses.length,
                        itemBuilder: (context, index) {
                          final ExpenseEntity expense = expenses[index];
                          return WidgetExpenseCard(
                            expense: expense,
                            onEdit: () => context.push(
                              AppRoutes.expenseForm,
                              extra: expense,
                            ),
                            onDelete: () => _confirmDelete(context, expense),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
          }
        },
      ),
    );
  }

  void _getExpenses(BuildContext context) {
    context.read<ExpenseBloc>().add(const LoadExpenses());
  }

  void _confirmDelete(BuildContext context, ExpenseEntity expense) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(AppStrings.deleteExpenseTitle),
        content: const Text(AppStrings.deleteExpenseMessage),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              context.pop();
              _deleteExpense(expense.id);
            },
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
  }

  void _deleteExpense(String id) {
    context.read<ExpenseBloc>().add(DeleteExpenseEvent(id: id));
  }
}
