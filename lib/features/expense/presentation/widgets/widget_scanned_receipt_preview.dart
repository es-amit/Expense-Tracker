import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_strings.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/entities/scanned_receipt_entity.dart';
import 'widget_category_chip.dart';

class WidgetScannedReceiptPreview extends StatefulWidget {
  const WidgetScannedReceiptPreview({
    super.key,
    required this.scannedReceipt,
    required this.onConfirm,
  });

  final ScannedReceiptEntity scannedReceipt;

  /// Called with the (possibly user-edited) values when tapping "Confirm".
  final void Function({
    required String merchantName,
    required double? amount,
    required ExpenseCategory? category,
    required DateTime? date,
  })
  onConfirm;

  @override
  State<WidgetScannedReceiptPreview> createState() =>
      _WidgetScannedReceiptPreviewState();
}

class _WidgetScannedReceiptPreviewState
    extends State<WidgetScannedReceiptPreview> {
  late final TextEditingController _merchantController;
  late final TextEditingController _amountController;
  late ExpenseCategory? _selectedCategory;
  late DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    final r = widget.scannedReceipt;
    _merchantController = TextEditingController(text: r.merchantName ?? '');
    _amountController = TextEditingController(
      text: r.amount != null ? r.amount!.toStringAsFixed(2) : '',
    );
    _selectedCategory = r.category;
    _selectedDate = r.transactionDate;
  }

  @override
  void dispose() {
    _merchantController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _confirm() {
    final double? amount = double.tryParse(_amountController.text.trim());
    widget.onConfirm(
      merchantName: _merchantController.text.trim(),
      amount: amount,
      category: _selectedCategory,
      date: _selectedDate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          AppStrings.reviewExtractedData,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: .w600),
        ),
        Text(
          AppStrings.reviewSubtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: 16),

        // Merchant
        TextFormField(
          controller: _merchantController,
          decoration: const InputDecoration(
            labelText: AppStrings.merchantName,
            prefixIcon: Icon(Icons.store_outlined),
          ),
          textCapitalization: .words,
        ),
        const SizedBox(height: 12),

        // Amount
        TextFormField(
          controller: _amountController,
          decoration: const InputDecoration(
            labelText: AppStrings.amount,
            prefixText: '\$ ',
            prefixIcon: Icon(Icons.attach_money_outlined),
          ),
          keyboardType: const .numberWithOptions(decimal: true),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
          ],
        ),
        const SizedBox(height: 16),

        // Category
        Text(AppStrings.category, style: theme.textTheme.bodySmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ExpenseCategory.values.map((c) {
            return WidgetCategoryChip(
              category: c,
              isSelected: _selectedCategory == c,
              onTap: () => setState(() => _selectedCategory = c),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),

        // Date
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.calendar_today_outlined),
          title: const Text(AppStrings.date),
          subtitle: Text(
            _selectedDate != null
                ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                : 'Not detected',
          ),
          onTap: _pickDate,
        ),
        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _confirm,
            icon: const Icon(Icons.check),
            label: const Text(AppStrings.confirmAndFill),
          ),
        ),
      ],
    );
  }
}
