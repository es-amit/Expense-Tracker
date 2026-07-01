import 'dart:io' show File;

import '../../../features/expense/data/models/expense_model.dart';

abstract interface class AiClient {
  Future<Map<String, dynamic>> scanReceipt(File image);

  Future<Map<String, dynamic>> generateInsights(List<ExpenseModel> expenses);
}
