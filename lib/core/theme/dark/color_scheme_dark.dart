import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';

class ColorSchemeDark {
  ColorSchemeDark._init();
  static ColorSchemeDark? _instance;
  static ColorSchemeDark get instance {
    _instance ??= ColorSchemeDark._init();
    return _instance!;
  }

  // Primary
  final Color primary = AppColors.darkPrimary;
  final Color primaryVariant = AppColors.darkPrimaryVariant;
  final Color onPrimary = AppColors.darkOnPrimary;

  // Secondary
  final Color secondary = AppColors.darkSecondary;
  final Color secondaryVariant = AppColors.darkSecondaryVariant;
  final Color onSecondary = AppColors.darkOnSecondary;

  // Background
  final Color background = AppColors.darkBackground;
  final Color surface = AppColors.darkSurface;
  final Color onBackground = AppColors.darkOnBackground;
  final Color onSurface = AppColors.darkOnSurface;

  // Error
  final Color error = AppColors.darkError;
  final Color onError = AppColors.darkOnError;

  // Custom colors
  final Color cardBackground = AppColors.darkSurface;
  final Color divider = AppColors.darkDivider;
  final Color shimmerBase = AppColors.darkDivider;
  final Color shimmerHighlight = AppColors.darkShimmerHighlight;

  // Text colors
  final Color textPrimary = AppColors.darkOnSurface;
  final Color textSecondary = AppColors.darkTextSecondary;
  final Color textHint = AppColors.darkTextHint;

  // Status colors
  final Color success = AppColors.darkSuccess;
  final Color warning = AppColors.darkWarning;
  final Color info = AppColors.darkInfo;
}
