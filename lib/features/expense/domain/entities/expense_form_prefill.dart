import 'expense_category.dart';

/// Carries AI-extracted values from the scanner to the expense form.
class ExpenseFormPrefill {
  const ExpenseFormPrefill({
    this.merchantName,
    this.amount,
    this.category,
    this.transactionDate,
  });

  final String? merchantName;
  final double? amount;
  final ExpenseCategory? category;
  final DateTime? transactionDate;
}
