import 'dart:io';

import 'package:expense_tracker/core/error/exceptions.dart';
import 'package:expense_tracker/core/services/ai/ai_client.dart';
import 'package:expense_tracker/features/expense/data/models/scanned_reciept_model.dart';

abstract interface class ExpenseAiDataSource {
  Future<ScannedReceiptModel> scanReceipt({required File receiptImage});
}

class ExpenseAiDataSourceImpl implements ExpenseAiDataSource {
  final AiClient aiClient;
  const ExpenseAiDataSourceImpl(this.aiClient);

  @override
  Future<ScannedReceiptModel> scanReceipt({required File receiptImage}) async {
    final response = await aiClient.scanReceipt(receiptImage);

    final bool isReceipt = response['is_receipt'] != false;
    final ScannedReceiptModel model = ScannedReceiptModel.fromJson(response);

    if (!isReceipt || (model.merchantName == null && model.amount == null)) {
      throw const NotAReceiptException();
    }

    return model;
  }
}
