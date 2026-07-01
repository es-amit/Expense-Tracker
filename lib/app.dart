import 'package:expense_tracker/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

import 'core/routes/app_router.dart';
import 'core/theme/dark/dark_theme.dart';
import 'core/theme/light/light_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppStrings.appName,
      theme: LightTheme.instance.theme,
      darkTheme: DarkTheme.instance.theme,
      themeMode: ThemeMode.system,
      routerConfig: AppRouter.router,
    );
  }
}
