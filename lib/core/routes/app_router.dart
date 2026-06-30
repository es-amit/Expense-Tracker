import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const splash = '/';
  static const roleSelection = '/role-selection';
  static const auth = '/auth';
  static const adminDashboard = '/admin';
  static const adminSellers = '/admin/sellers';
  static const adminProducts = '/admin/products';
  static const sellerDashboard = '/seller';
  static const sellerProfileSetup = '/seller/setup';
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.splash,
    routes: <RouteBase>[
      // GoRoute(
      //   path: AppRoutes.splash,
      //   name: 'splash',
      //   pageBuilder: (BuildContext context, GoRouterState state) {
      //     return AppTransitions.fade(
      //       state,
      //       BlocProvider.value(
      //         value: sl<SplashCubit>(),
      //         child: const SplashPage(),
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.roleSelection,
      //   name: 'role-selection',
      //   pageBuilder: (BuildContext context, GoRouterState state) {
      //     return AppTransitions.slide(state, const RoleSelectionPage());
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.auth,
      //   name: 'auth',
      //   pageBuilder: (BuildContext context, GoRouterState state) {
      //     return AppTransitions.slide(state, const AuthPage());
      //   },
      // ),
      //
      // // Admin Shell Route
      // StatefulShellRoute.indexedStack(
      //   builder: (context, state, navigationShell) {
      //     return BlocProvider(
      //       create: (_) => sl<AdminCubit>(),
      //       child: AdminDashboardPage(navigationShell: navigationShell),
      //     );
      //   },
      //   branches: [
      //     StatefulShellBranch(
      //       routes: [
      //         GoRoute(
      //           path: AppRoutes.adminDashboard,
      //           redirect: (_, _) => AppRoutes.adminSellers,
      //         ),
      //         GoRoute(
      //           path: AppRoutes.adminSellers,
      //           pageBuilder: (_, _) =>
      //               const NoTransitionPage(child: WidgetSellersTab()),
      //         ),
      //       ],
      //     ),
      //     StatefulShellBranch(
      //       routes: [
      //         GoRoute(
      //           path: AppRoutes.adminProducts,
      //           pageBuilder: (context, state) =>
      //               const NoTransitionPage(child: WidgetActiveProducts()),
      //         ),
      //       ],
      //     ),
      //   ],
      // ),
      //
      // GoRoute(
      //   path: AppRoutes.sellerDashboard,
      //   name: 'seller',
      //   pageBuilder: (BuildContext context, GoRouterState state) {
      //     return AppTransitions.slide(
      //       state,
      //       BlocProvider(
      //         create: (_) => sl<SellerCubit>(),
      //         child: const SellerDashboardPage(),
      //       ),
      //     );
      //   },
      // ),
      // GoRoute(
      //   path: AppRoutes.sellerProfileSetup,
      //   name: 'seller-setup',
      //   pageBuilder: (BuildContext context, GoRouterState state) {
      //     return AppTransitions.slide(
      //       state,
      //       BlocProvider(
      //         create: (_) => sl<SellerCubit>(),
      //         child: const SellerProfileSetupPage(),
      //       ),
      //     );
      //   },
      // ),
    ],
  );
}
