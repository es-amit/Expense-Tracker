import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/expense/domain/entities/expense_entity.dart';
import '../../features/expense/presentation/bloc/expense_bloc.dart';
import '../../features/expense/presentation/bloc/expense_event.dart';
import '../../features/expense/presentation/pages/expense_form_page.dart';
import '../../features/expense/presentation/pages/expense_history_page.dart';
import '../../features/expense/presentation/pages/expense_list_page.dart';
import '../../features/expense/presentation/pages/main_shell_page.dart';
import '../../injection_container.dart';
import 'app_transitions.dart';

class AppRoutes {
  static const expenses = '/expenses';
  static const history = '/history';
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
      // Form is pushed above the shell so the bottom nav is hidden.
      GoRoute(
        path: AppRoutes.expenseForm,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) {
          final ExpenseEntity? expense = state.extra as ExpenseEntity?;
          return AppTransitions.slide(
            state,
            // Reuse the singleton bloc so mutations reflect in all tabs.
            BlocProvider.value(
              value: sl<ExpenseBloc>(),
              child: ExpenseFormPage(expense: expense),
            ),
          );
        },
      ),

      // Shell: provides ExpenseBloc + bottom nav for all three tabs.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return BlocProvider(
            create: (_) => sl<ExpenseBloc>()..add(const LoadExpenses()),
            child: MainShellPage(navigationShell: navigationShell),
          );
        },
        branches: [
          // Tab 0 – Home (expense list)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.expenses,
                pageBuilder: (context, state) =>
                    AppTransitions.fade(state, const ExpenseListPage()),
              ),
            ],
          ),

          // Tab 1 – History
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                pageBuilder: (context, state) =>
                    AppTransitions.fade(state, const ExpenseHistoryPage()),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
