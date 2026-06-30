import 'dart:async';

import 'package:expense_tracker/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

import 'widget_loader.dart';

class LoadingView {
  LoadingView._internal();

  static final LoadingView _instance = LoadingView._internal();

  factory LoadingView.instance() => _instance;

  _DialogController? _controller;

  void show({
    required BuildContext context,
    String text = 'Loading...',
    double? progress,
  }) {
    if (_controller?.update(text, progress) ?? false) {
      return;
    }

    _controller = _showDialog(context: context, text: text, progress: progress);
  }

  void hide() {
    _controller?.close();
    _controller = null;
  }

  _DialogController _showDialog({
    required BuildContext context,
    required String text,
    double? progress,
  }) {
    final textStream = StreamController<String>.broadcast();
    final progressStream = StreamController<double?>.broadcast();

    textStream.add(text);
    progressStream.add(progress);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return PopScope(
          canPop: false,
          child: Dialog(
            backgroundColor: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: StreamBuilder<double?>(
                stream: progressStream.stream,
                initialData: progress,
                builder: (context, progressSnap) {
                  final progressValue = progressSnap.data;

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (progressValue != null) ...[
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Transform.scale(
                              scale: 1.2,
                              child: TweenAnimationBuilder<double>(
                                duration: const Duration(milliseconds: 300),
                                tween: Tween<double>(
                                  begin: 0,
                                  end: progressValue,
                                ),
                                curve: Curves.easeInOut,
                                builder: (context, value, child) {
                                  return WidgetLoader(
                                    strokeWidth: 4,
                                    progress: value,
                                    backgroundColor: AppColors.grey,
                                  );
                                },
                              ),
                            ),
                            Text('${(progressValue * 100).toInt()}%'),
                          ],
                        ),
                      ] else ...[
                        const WidgetLoader(),
                      ],
                      const SizedBox(height: 16),
                      StreamBuilder<String>(
                        stream: textStream.stream,
                        initialData: text,
                        builder: (_, textSnap) {
                          return Text(
                            textSnap.data ?? '',
                            textAlign: TextAlign.center,
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );

    return _DialogController(
      close: () {
        textStream.close();
        progressStream.close();
        Navigator.of(context, rootNavigator: true).pop();
        return true;
      },
      update: (text, progress) {
        textStream.add(text);
        progressStream.add(progress);
        return true;
      },
    );
  }
}

class _DialogController {
  final bool Function() close;
  final bool Function(String text, double? progress) update;

  _DialogController({required this.close, required this.update});
}
