import 'package:expense_tracker/core/constants/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/expense/expense_bloc.dart';
import '../bloc/expense/expense_event.dart';

void confirmDelete(BuildContext context, String id) {
  showDialog<void>(
    context: context,
    // `showDialog` defaults to the root navigator, which sits above the
    // shell's BlocProvider scope. Use the nearest navigator instead so the
    // dialog can still find ExpenseBloc via context.read.
    useRootNavigator: false,
    builder: (_) => _DeleteExpenseDialog(id: id),
  );
}

class _DeleteExpenseDialog extends StatelessWidget {
  final String id;
  const _DeleteExpenseDialog({required this.id});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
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
            context.read<ExpenseBloc>().add(DeleteExpenseEvent(id: id));
          },
          child: const Text(AppStrings.delete),
        ),
      ],
    );
  }
}
