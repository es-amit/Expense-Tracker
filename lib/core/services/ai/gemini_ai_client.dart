import 'dart:convert';
import 'dart:io';

import 'package:expense_tracker/core/constants/app_config.dart';
import 'package:expense_tracker/features/expense/data/models/expense_model.dart';
import 'package:expense_tracker/features/expense/domain/entities/expense_category.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import 'ai_client.dart';

class GeminiAiClient implements AiClient {
  GeminiAiClient({required String apiKey})
    : _model = GenerativeModel(model: AppConfig.geminiModel, apiKey: apiKey);

  final GenerativeModel _model;

  @override
  Future<Map<String, dynamic>> scanReceipt(File image) async {
    final bytes = await image.readAsBytes();
    final prompt = AppConfig.receiptGeneratePrompt;

    final response = await _model.generateContent([
      Content.multi([TextPart(prompt), DataPart(_mimeType(image.path), bytes)]),
    ]);

    final cleaned = _cleanResponse(response.text ?? '');

    return jsonDecode(cleaned) as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> generateInsights(
    List<ExpenseModel> expenses,
  ) async {
    final String summary = expenses
        .map(
          (e) =>
              '- ${e.category.value}: \$${e.amount.toStringAsFixed(2)} '
              'at ${e.merchantName} on ${e.transactionDate.toIso8601String().split('T').first}',
        )
        .join('\n');

    final prompt = AppConfig.buildSpendingInsightPrompt(summary);
    final response = await _model.generateContent([Content.text(prompt)]);

    final cleaned = _cleanResponse(response.text ?? '');

    return jsonDecode(cleaned) as Map<String, dynamic>;
  }

  String _cleanResponse(String response) {
    return response
        .replaceAll(RegExp(r'```json\s*'), '')
        .replaceAll(RegExp(r'```\s*'), '')
        .trim();
  }

  String _mimeType(String path) {
    switch (path.split('.').last.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'heic':
        return 'image/heic';
      default:
        return 'image/jpeg';
    }
  }
}
