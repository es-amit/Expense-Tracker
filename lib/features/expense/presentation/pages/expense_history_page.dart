import 'package:expense_tracker/core/utils/app_helper.dart';
import 'package:expense_tracker/core/widgets/widget_error.dart';
import 'package:expense_tracker/features/expense/presentation/widgets/delete_expense_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/widget_loader.dart';
import '../../domain/entities/expense_entity.dart';
import '../bloc/expense/expense_bloc.dart';
import '../bloc/expense/expense_event.dart';
import '../bloc/expense/expense_state.dart';
import '../widgets/widget_empty_expenses.dart';
import '../widgets/widget_expense_card.dart';

/// History tab — expenses grouped by month with sticky month headers.
class ExpenseHistoryPage extends StatefulWidget {
  const ExpenseHistoryPage({super.key});

  @override
  State<ExpenseHistoryPage> createState() => _ExpenseHistoryPageState();
}

class _ExpenseHistoryPageState extends State<ExpenseHistoryPage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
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

  /// Groups a sorted expense list by "MMMM yyyy" month label.
  Map<String, List<ExpenseEntity>> _groupByMonth(List<ExpenseEntity> expenses) {
    final Map<String, List<ExpenseEntity>> grouped = {};
    for (final expense in expenses) {
      final key = DateFormat('MMMM yyyy').format(expense.transactionDate);
      grouped.putIfAbsent(key, () => []).add(expense);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.expenseHistory),
        centerTitle: false,
      ),
      body: BlocBuilder<ExpenseBloc, ExpenseState>(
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
            case .loading:
              return const WidgetLoader();

            case .error:
              final errorMessage = response.message;
              return WidgetError(
                error: errorMessage,
                onRetry: () => _getExpenses(context),
              );

            case .completed:
              final expenses = response.data ?? [];

              if (expenses.isEmpty) {
                return const WidgetEmptyExpenses();
              }

              final grouped = _groupByMonth(expenses);

              // Flatten into a mixed list of headers + expenses
              final List<_HistoryItem> items = [];
              for (final entry in grouped.entries) {
                items.add(_HistoryItem.header(entry.key));
                for (final expense in entry.value) {
                  items.add(_HistoryItem.expense(expense));
                }
              }

              return CustomScrollView(
                controller: _scrollController,
                slivers: [
                  SliverList.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      if (item.isHeader) {
                        return _MonthHeader(label: item.header!);
                      }
                      final expense = item.expense!;
                      return WidgetExpenseCard(
                        expense: expense,
                        onEdit: () =>
                            context.push(AppRoutes.expenseForm, extra: expense),
                        onDelete: () => confirmDelete(context, expense.id),
                      );
                    },
                  ),
                ],
              );
          }
        },
      ),
    );
  }
}

// ─── Internal models ────────────────────────────────────────────────────────

class _HistoryItem {
  const _HistoryItem._({this.header, this.expense});

  factory _HistoryItem.header(String label) => _HistoryItem._(header: label);

  factory _HistoryItem.expense(ExpenseEntity e) => _HistoryItem._(expense: e);

  final String? header;
  final ExpenseEntity? expense;

  bool get isHeader => header != null;
}

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.xs,
      ),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Divider(color: Theme.of(context).dividerColor)),
        ],
      ),
    );
  }
}
