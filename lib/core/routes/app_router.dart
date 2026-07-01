import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/expense/domain/entities/expense_entity.dart';
import '../../features/expense/domain/entities/expense_form_prefill.dart';
import '../../features/expense/presentation/bloc/analytics/analytics_bloc.dart';
import '../../features/expense/presentation/bloc/expense/expense_bloc.dart';
import '../../features/expense/presentation/pages/analytics_page.dart';
import '../../features/expense/presentation/pages/expense_form_page.dart';
import '../../features/expense/presentation/pages/expense_history_page.dart';
import '../../features/expense/presentation/pages/expense_list_page.dart';
import '../../features/expense/presentation/pages/main_shell_page.dart';
import '../../features/expense/presentation/pages/receipt_scanner_page.dart';
import '../../injection_container.dart';
import 'app_transitions.dart';

class AppRoutes {
  static const expenses = '/expenses';
  static const history = '/history';
  static const analytics = '/analytics';
  static const expenseForm = '/expenses/form';
  static const receiptScanner = '/receipt-scanner';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.expenses,
    routes: [
      GoRoute(
        path: AppRoutes.receiptScanner,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) => AppTransitions.slide(
          state,
          BlocProvider.value(
            value: sl<ExpenseBloc>(),
            child: const ReceiptScannerPage(),
          ),
        ),
      ),

      GoRoute(
        path: AppRoutes.expenseForm,
        parentNavigatorKey: _rootNavigatorKey,
        pageBuilder: (context, state) {
          final extra = state.extra;
          final ExpenseEntity? expense = extra is ExpenseEntity ? extra : null;
          final ExpenseFormPrefill? prefill = extra is ExpenseFormPrefill
              ? extra
              : null;
          return AppTransitions.slide(
            state,
            BlocProvider.value(
              value: sl<ExpenseBloc>(),
              child: ExpenseFormPage(expense: expense, prefill: prefill),
            ),
          );
        },
      ),

      // Shell: provides ExpenseBloc + AnalyticsBloc + bottom nav for all 3 tabs.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(value: sl<ExpenseBloc>()),
              BlocProvider.value(value: sl<AnalyticsBloc>()),
            ],
            child: MainShellPage(navigationShell: navigationShell),
          );
        },
        branches: [
          // Tab 0 – Home (expense list)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.expenses,
                pageBuilder: (context, state) {
                  return AppTransitions.fade(state, const ExpenseListPage());
                },
              ),
            ],
          ),

          // Tab 1 – History
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.history,
                pageBuilder: (context, state) {
                  return AppTransitions.fade(state, const ExpenseHistoryPage());
                },
              ),
            ],
          ),

          // Tab 2 – Analytics
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.analytics,
                pageBuilder: (context, state) {
                  return AppTransitions.fade(state, const AnalyticsPage());
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
