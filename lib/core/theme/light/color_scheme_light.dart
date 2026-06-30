import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class ColorSchemeLight {
  ColorSchemeLight._init();
  static ColorSchemeLight? _instance;
  static ColorSchemeLight get instance {
    _instance ??= ColorSchemeLight._init();
    return _instance!;
  }

  // Primary
  final Color primary = AppColors.lightPrimary;
  final Color primaryVariant = AppColors.lightPrimaryVariant;
  final Color onPrimary = AppColors.lightOnPrimary;

  // Secondary
  final Color secondary = AppColors.lightSecondary;
  final Color secondaryVariant = AppColors.lightSecondaryVariant;
  final Color onSecondary = AppColors.lightOnSecondary;

  // Background
  final Color background = AppColors.lightBackground;
  final Color surface = AppColors.lightSurface;
  final Color onBackground = AppColors.lightOnBackground;
  final Color onSurface = AppColors.lightOnSurface;

  // Error
  final Color error = AppColors.lightError;
  final Color onError = AppColors.lightOnError;

  // Custom colors
  final Color cardBackground = AppColors.lightSurface;
  final Color divider = AppColors.lightDivider;
  final Color shimmerBase = AppColors.lightDivider;
  final Color shimmerHighlight = AppColors.lightBackground;

  // Text colors
  final Color textPrimary = AppColors.lightTextPrimary;
  final Color textSecondary = AppColors.lightTextSecondary;
  final Color textHint = AppColors.lightTextHint;

  // Status colors
  final Color success = AppColors.lightSuccess;
  final Color warning = AppColors.lightWarning;
  final Color info = AppColors.lightInfo;
}
