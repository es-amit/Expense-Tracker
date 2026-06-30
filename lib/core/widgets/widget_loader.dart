import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WidgetLoader extends StatelessWidget {
  final double strokeWidth;
  final Color? color;
  final Color? backgroundColor;
  final double? progress;
  final BoxConstraints? constraints;

  const WidgetLoader({
    super.key,
    this.strokeWidth = 4,
    this.color,
    this.backgroundColor,
    this.progress,
    this.constraints,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final indicatorColor = color ?? colorScheme.primary;

    /// 🍎 iOS Loader
    if (Platform.isIOS) {
      return Center(
        child: CupertinoActivityIndicator(
          radius: (constraints?.maxWidth ?? 30) / 2,
          color: indicatorColor,
        ),
      );
    }

    /// 🤖 Android / Material Loader
    return Center(
      child: RepaintBoundary(
        child: SizedBox(
          width: constraints?.maxWidth ?? 40,
          height: constraints?.maxHeight ?? 40,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: strokeWidth,
            strokeCap: StrokeCap.round,
            color: indicatorColor,
            backgroundColor:
                backgroundColor ?? colorScheme.surfaceContainerHighest,
          ),
        ),
      ),
    );
  }
}
