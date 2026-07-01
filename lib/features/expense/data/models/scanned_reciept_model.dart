import 'package:expense_tracker/features/expense/domain/entities/scanned_receipt_entity.dart';

import '../../domain/entities/expense_category.dart';

class ScannedReceiptModel extends ScannedReceiptEntity {
  const ScannedReceiptModel({
    super.merchantName,
    super.amount,
    super.category,
    super.transactionDate,
  });

  factory ScannedReceiptModel.fromJson(Map<String, dynamic> json) {
    return ScannedReceiptModel(
      merchantName: json['merchant_name'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      category: json['category'] == null
          ? null
          : ExpenseCategoryExtension.fromValue(json['category'].toString()),
      transactionDate: json['transaction_date'] == null
          ? null
          : DateTime.tryParse(json['transaction_date']),
    );
  }
}
