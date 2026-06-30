import 'package:expense_tracker/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class AppHelper {
  static void showSnackBar(BuildContext context, String? message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message ?? AppStrings.somethingWentWrong)),
      );
  }

  static bool isBottom(ScrollController controller) {
    return controller.position.pixels >=
        controller.position.maxScrollExtent - 200;
  }
}
