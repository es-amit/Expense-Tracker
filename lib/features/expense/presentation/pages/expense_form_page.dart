import 'package:expense_tracker/core/utils/app_helper.dart';
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/core/widgets/loading_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/routes/app_router.dart';
import '../../domain/entities/expense_category.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/entities/expense_form_prefill.dart';
import '../bloc/expense/expense_bloc.dart';
import '../bloc/expense/expense_event.dart';
import '../bloc/expense/expense_state.dart';
import '../widgets/widget_category_chip.dart';

/// Shared page for adding and editing an expense.
class ExpenseFormPage extends StatefulWidget {
  const ExpenseFormPage({super.key, this.expense, this.prefill});

  /// When non-null the form operates in edit mode.
  final ExpenseEntity? expense;

  /// Pre-fills the form with AI-extracted values from a scanned receipt.
  final ExpenseFormPrefill? prefill;

  @override
  State<ExpenseFormPage> createState() => _ExpenseFormPageState();
}

class _ExpenseFormPageState extends State<ExpenseFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _merchantController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  ExpenseCategory? _selectedCategory;
  DateTime _selectedDate = DateTime.now();
  bool get _isEditMode => widget.expense != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      final ExpenseEntity e = widget.expense!;
      _merchantController.text = e.merchantName;
      _amountController.text = e.amount.toStringAsFixed(2);
      _noteController.text = e.note ?? '';
      _selectedCategory = e.category;
      _selectedDate = e.transactionDate;
    } else if (widget.prefill != null) {
      final ExpenseFormPrefill p = widget.prefill!;
      _merchantController.text = p.merchantName ?? '';
      _amountController.text = p.amount != null
          ? p.amount!.toStringAsFixed(2)
          : '';
      _selectedCategory = p.category;
      _selectedDate = p.transactionDate ?? DateTime.now();
    }
  }

  @override
  void dispose() {
    _merchantController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // Category is mandatory
    if (_selectedCategory == null) {
      AppHelper.showSnackBar(context, AppStrings.categoryRequired);
      return;
    }

    final double amount = double.parse(_amountController.text.trim());
    final now = DateTime.now();

    if (_isEditMode) {
      final ExpenseEntity updated = widget.expense!.copyWith(
        merchantName: _merchantController.text.trim(),
        amount: amount,
        category: _selectedCategory,
        transactionDate: _selectedDate,
        note: _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
        updatedAt: now,
      );
      context.read<ExpenseBloc>().add(UpdateExpenseEvent(expense: updated));
    } else {
      final ExpenseEntity newExpense = ExpenseEntity(
        id: const Uuid().v4(),
        merchantName: _merchantController.text.trim(),
        amount: amount,
        category: _selectedCategory!,
        transactionDate: _selectedDate,
        note: _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
        createdAt: now,
        updatedAt: now,
      );
      context.read<ExpenseBloc>().add(AddExpenseEvent(expense: newExpense));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ExpenseBloc, ExpenseState>(
      listenWhen: _listenWhen,
      listener: (context, state) {
        final actionResponse = state.actionResponse;
        final status = actionResponse?.status;
        switch (status) {
          case null:
            LoadingView.instance().hide();
            break;

          case .loading:
            LoadingView.instance().show(context: context);
            break;

          case .completed:
            final message = _isEditMode
                ? AppStrings.expenseUpdated
                : AppStrings.expenseAdded;
            LoadingView.instance().hide();
            AppHelper.showSnackBar(context, message);
            context.go(AppRoutes.expenses);
            break;

          case .error:
            LoadingView.instance().hide();
            final message = actionResponse?.message;
            AppHelper.showSnackBar(context, message);
            break;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _isEditMode ? AppStrings.editExpense : AppStrings.addExpense,
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const .all(AppSpacing.md),
            children: [
              if (widget.prefill != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      context,
                    ).colorScheme.primaryContainer.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Pre-filled from scanned receipt. Review and edit before saving.',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],
              TextFormField(
                controller: _merchantController,
                decoration: const InputDecoration(
                  labelText: AppStrings.merchantName,
                  hintText: AppStrings.merchantHint,
                ),
                textCapitalization: .words,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppStrings.merchantRequired;
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: AppStrings.amount,
                  hintText: AppStrings.amountHint,
                  prefixText: '\$ ',
                ),
                keyboardType: const .numberWithOptions(decimal: true),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                ],
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return AppStrings.amountRequired;
                  }
                  final double? parsed = double.tryParse(value.trim());
                  if (parsed == null) return AppStrings.amountInvalid;
                  if (parsed <= 0) return AppStrings.amountMustBePositive;
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                AppStrings.category,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: ExpenseCategory.values.map((c) {
                  return WidgetCategoryChip(
                    category: c,
                    isSelected: _selectedCategory == c,
                    onTap: () => setState(() => _selectedCategory = c),
                  );
                }).toList(),
              ),
              const SizedBox(height: AppSpacing.lg),
              ListTile(
                contentPadding: .zero,
                leading: const Icon(Icons.calendar_today_outlined),
                title: const Text(AppStrings.date),
                subtitle: Text(
                  '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                ),
                onTap: _pickDate,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(
                  labelText: AppStrings.note,
                  hintText: AppStrings.noteHint,
                ),
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.xl),
              CustomButton(onPressed: _submit, child: Text(AppStrings.save)),
            ],
          ),
        ),
      ),
    );
  }

  bool _listenWhen(ExpenseState p, ExpenseState c) {
    final pActionResponse = p.actionResponse?.status;
    final cActionResponse = c.actionResponse?.status;
    return pActionResponse != cActionResponse;
  }
}
