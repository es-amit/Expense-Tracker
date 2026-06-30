import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/expense/domain/entities/expense_entity.dart';
import '../../features/expense/presentation/bloc/expense_bloc.dart';
import '../../features/expense/presentation/pages/expense_form_page.dart';
import '../../features/expense/presentation/pages/expense_list_page.dart';
import '../../injection_container.dart' show sl;
import 'app_transitions.dart';

class AppRoutes {
  static const expenses = '/expenses';
  static const expenseForm = '/expenses/form';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.expenses,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(create: (_) => sl<ExpenseBloc>(), child: child);
        },
        routes: [
          GoRoute(
            path: AppRoutes.expenses,
            name: 'expenses',
            pageBuilder: (context, state) {
              return AppTransitions.fade(state, const ExpenseListPage());
            },
          ),
          GoRoute(
            path: AppRoutes.expenseForm,
            name: 'expense-form',
            pageBuilder: (context, state) {
              final ExpenseEntity? expense = state.extra as ExpenseEntity?;
              return AppTransitions.slide(
                state,
                ExpenseFormPage(expense: expense),
              );
            },
          ),
        ],
      ),
    ],
  );
}
