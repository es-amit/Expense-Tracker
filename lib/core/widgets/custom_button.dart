import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Widget child;
  final double radius;
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.radius = 8,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      height: 35,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: .circular(radius)),
          backgroundColor: isDark ? AppColors.white : AppColors.brandInk,
          foregroundColor: isDark ? AppColors.brandInk : AppColors.white,
        ),
        child: child,
      ),
    );
  }
}
