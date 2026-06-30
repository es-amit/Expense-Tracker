import 'dart:io';

import 'package:expense_tracker/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomDialog extends StatelessWidget {
  final String? title, message, left, right;
  final bool iOSRedButton;
  final VoidCallback? leftClick, rightClick;

  const CustomDialog({
    super.key,
    this.title = '',
    required this.message,
    required this.left,
    required this.right,
    required this.leftClick,
    required this.rightClick,
    this.iOSRedButton = false,
  });

  @override
  Widget build(BuildContext context) {
    const fontFamily = 'AppFont';

    if (Platform.isIOS) {
      final cupertinoTheme = CupertinoTheme.of(context);

      return CupertinoAlertDialog(
        title: title != ''
            ? Text(
                title!,
                style: TextStyle(
                  fontFamily: fontFamily,
                  fontSize: 15,
                  color: cupertinoTheme.textTheme.textStyle.color,
                ),
              )
            : null,
        content: Text(
          message!,
          style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            color: cupertinoTheme.textTheme.textStyle.color,
          ),
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: leftClick,
            child: Text(
              left!,
              style: TextStyle(
                fontFamily: fontFamily,
                fontSize: 15,
                color: cupertinoTheme.primaryColor,
              ),
            ),
          ),
          CupertinoDialogAction(
            isDestructiveAction: iOSRedButton,
            onPressed: rightClick,
            child: Text(
              right!,
              style: TextStyle(
                fontFamily: fontFamily,
                fontSize: 15,
                color: iOSRedButton
                    ? AppColors.destructive
                    : cupertinoTheme.primaryColor,
              ),
            ),
          ),
        ],
      );
    }

    /// ANDROID / MATERIAL
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return AlertDialog(
      backgroundColor: colorScheme.surface,
      title: title != ''
          ? Text(
              title!,
              style: theme.textTheme.titleMedium?.copyWith(
                fontFamily: fontFamily,
                color: colorScheme.onSurface,
              ),
            )
          : null,
      content: Text(
        message!,
        style: theme.textTheme.bodyMedium?.copyWith(
          fontFamily: fontFamily,
          color: colorScheme.onSurface,
        ),
      ),
      actions: [
        TextButton(
          onPressed: leftClick,
          child: Text(
            left!,
            style: TextStyle(
              fontFamily: fontFamily,
              color: colorScheme.primary,
            ),
          ),
        ),
        TextButton(
          onPressed: rightClick,
          child: Text(
            right!,
            style: TextStyle(
              fontFamily: fontFamily,
              color: iOSRedButton ? colorScheme.error : colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
