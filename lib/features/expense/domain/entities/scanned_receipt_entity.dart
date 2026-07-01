import 'package:equatable/equatable.dart';

import 'expense_category.dart';

/// Holds the AI-extracted fields from a receipt image.
/// All fields are nullable because OCR may miss values.
class ScannedReceiptEntity extends Equatable {
  const ScannedReceiptEntity({
    this.merchantName,
    this.amount,
    this.category,
    this.transactionDate,
  });

  final String? merchantName;
  final double? amount;
  final ExpenseCategory? category;
  final DateTime? transactionDate;

  bool get hasAnyData =>
      merchantName != null ||
      amount != null ||
      category != null ||
      transactionDate != null;

  @override
  List<Object?> get props => [merchantName, amount, category, transactionDate];
}
