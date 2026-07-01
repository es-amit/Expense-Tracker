import 'dart:io';

import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/loading_view.dart';
import 'package:expense_tracker/features/expense/presentation/bloc/expense_bloc.dart';
import 'package:expense_tracker/features/expense/presentation/bloc/expense_event.dart';
import 'package:expense_tracker/features/expense/presentation/bloc/expense_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/utils/app_helper.dart';
import '../../../../core/widgets/widget_image_source_picker.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/entities/expense_form_prefill.dart';
import '../widgets/widget_scanned_receipt_preview.dart';

/// Full-screen receipt scanning flow:
/// 1. Pick image from camera or gallery.
/// 2. Send to Gemini and show extracted data.
/// 3. User edits fields and taps Confirm → navigates to ExpenseFormPage prefilled.
class ReceiptScannerPage extends StatefulWidget {
  const ReceiptScannerPage({super.key});

  @override
  State<ReceiptScannerPage> createState() => _ReceiptScannerPageState();
}

class _ReceiptScannerPageState extends State<ReceiptScannerPage> {
  late ExpenseBloc expenseBloc;

  final ImagePicker _picker = ImagePicker();
  @override
  void initState() {
    super.initState();
    expenseBloc = context.read<ExpenseBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.scanReceipt),
        actions: [
          // BlocBuilder<ReceiptScannerBloc, ReceiptScannerState>(
          //   buildWhen: (p, c) => p.status != c.status,
          //   builder: (context, state) {
          //     if (state.isSuccess) {
          //       return TextButton.icon(
          //         onPressed: () {
          //           context.read<ReceiptScannerBloc>().add(
          //             const ResetScannerEvent(),
          //           );
          //         },
          //         icon: const Icon(Icons.refresh),
          //         label: const Text(AppStrings.rescan),
          //       );
          //     }
          //     return const SizedBox.shrink();
          //   },
          // ),
        ],
      ),
      body: BlocConsumer<ExpenseBloc, ExpenseState>(
        listenWhen: _listenWhen,
        listener: (context, state) {
          final scanReceiptState = state.scannedReceipt;
          final status = scanReceiptState?.status;
          switch (status) {
            case null:
              LoadingView.instance().hide();
              break;

            case .loading:
              LoadingView.instance().show(context: context);
              break;

            case .completed:
              LoadingView.instance().hide();
              break;

            case .error:
              LoadingView.instance().hide();
              final message =
                  scanReceiptState?.message ?? AppStrings.scanFailed;
              AppHelper.showSnackBar(context, message);
              break;
          }
        },
        buildWhen: _listenWhen,
        builder: (context, state) {
          final scanReceiptState = state.scannedReceipt;
          final status = scanReceiptState?.status;
          final scannedReceipt = scanReceiptState?.data;
          return SingleChildScrollView(
            padding: const .all(16),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                _ReceiptImageSection(onExtractData: _extractData),
                const SizedBox(height: 24),
                if (status == .error)
                  _ErrorRetry(onRetry: _showSourcePicker)
                else if (status == .completed && scannedReceipt != null)
                  WidgetScannedReceiptPreview(
                    scannedReceipt: scannedReceipt,
                    onConfirm: _onConfirm,
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showSourcePicker,
        icon: const Icon(Icons.camera_alt_outlined),
        label: const Text(AppStrings.scanReceipt),
      ),
    );
  }

  void _pickImage(ImageSource source) async {
    final xFile = await _picker.pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1920,
    );
    if (xFile == null || !mounted) return;

    expenseBloc.add(SelectFile(imageFile: xFile));
  }

  void _showSourcePicker() {
    WidgetImageSourcePicker.show(context, onSourceSelected: _pickImage);
  }

  void _extractData() {
    expenseBloc.add(const ScanReceiptImageEvent());
  }

  bool _listenWhen(ExpenseState p, ExpenseState c) {
    final pScanReceipt = p.scannedReceipt?.status;
    final cScanReceipt = c.scannedReceipt?.status;
    return pScanReceipt != cScanReceipt;
  }

  void _onConfirm({
    required String merchantName,
    required double? amount,
    required ExpenseCategory? category,
    required DateTime? date,
  }) {
    expenseBloc.add(RemoveFile());
    context.push(
      AppRoutes.expenseForm,
      extra: ExpenseFormPrefill(
        merchantName: merchantName,
        amount: amount,
        category: category,
        transactionDate: date,
      ),
    );
  }
}

class _ReceiptImageSection extends StatelessWidget {
  final VoidCallback onExtractData;
  const _ReceiptImageSection({required this.onExtractData});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocSelector<ExpenseBloc, ExpenseState, XFile?>(
      selector: (state) => state.selectedFile,
      builder: (context, imageFile) {
        return Column(
          mainAxisSize: .min,
          children: [
            if (imageFile == null)
              Container(
                height: 220,
                decoration: BoxDecoration(
                  border: .all(
                    color: theme.colorScheme.outline.withValues(alpha: 0.3),
                    style: .solid,
                  ),
                  borderRadius: .circular(16),
                  color: theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.4,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: .min,
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 52,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.noImageSelected,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else ...[
              ClipRRect(
                borderRadius: .circular(16),
                child: SizedBox(
                  height: 300,
                  child: Image.file(
                    File(imageFile.path),
                    // height: 280,
                    width: .infinity,
                    fit: .cover,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              CustomButton(
                onPressed: onExtractData,
                child: Text(AppStrings.extractData, textAlign: .center),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _ErrorRetry extends StatelessWidget {
  const _ErrorRetry({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Text(
          AppStrings.scanFailed,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text(AppStrings.rescan),
        ),
      ],
    );
  }
}
