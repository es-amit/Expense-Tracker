import 'package:expense_tracker/core/utils/app_helper.dart';
import 'package:expense_tracker/core/widgets/loading_view.dart';
import 'package:expense_tracker/core/widgets/widget_error.dart';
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
import '../widgets/delete_expense_dialog.dart';
import '../widgets/widget_empty_expenses.dart';
import '../widgets/widget_expense_card.dart';
import '../widgets/widget_expense_summary.dart';

/// Home tab — paginated expense list with summary header.
class ExpenseListPage extends StatefulWidget {
  const ExpenseListPage({super.key});

  @override
  State<ExpenseListPage> createState() => _ExpenseListPageState();
}

class _ExpenseListPageState extends State<ExpenseListPage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
    _getExpenses(context);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (AppHelper.isBottom(_scrollController)) {
      _getExpenses(context);
    }
  }

  void _getExpenses(BuildContext context) {
    context.read<ExpenseBloc>().add(const LoadExpenses());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.expenses),
        centerTitle: false,
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            heroTag: 'scan_receipt',
            onPressed: () => context.push(AppRoutes.receiptScanner),
            tooltip: AppStrings.scanReceipt,
            child: const Icon(Icons.document_scanner_outlined),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'add_expense',
            onPressed: () => context.push(AppRoutes.expenseForm),
            child: const Icon(Icons.add_rounded),
          ),
        ],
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
          final errorMessage = response.message;
          final expenses = response.data ?? [];

          // Loading 1st page
          if (status == .loading && expenses.isEmpty) {
            return const WidgetLoader();
          }
          // Error when no expense
          else if (status == .error && expenses.isEmpty) {
            return WidgetError(
              error: errorMessage,
              onRetry: () => _getExpenses(context),
            );
          }
          // No Expense
          else if (expenses.isEmpty) {
            return const WidgetEmptyExpenses();
          }

          // Success state
          final isLoading = status == .loading;
          return RefreshIndicator.adaptive(
            onRefresh: () async => _getExpenses(context),
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: WidgetExpenseSummary(expenses: expenses),
                ),
                SliverList.builder(
                  itemCount: expenses.length + (isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index >= expenses.length) {
                      return const Padding(
                        padding: .symmetric(vertical: AppSpacing.lg),
                        child: Center(child: WidgetLoader()),
                      );
                    }
                    final expense = expenses[index];
                    return WidgetExpenseCard(
                      expense: expense,
                      onEdit: () => _goToExpenseForm(expense),
                      onDelete: () => confirmDelete(context, expense.id),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _goToExpenseForm(ExpenseEntity expense) {
    context.push(AppRoutes.expenseForm, extra: expense);
  }
}
