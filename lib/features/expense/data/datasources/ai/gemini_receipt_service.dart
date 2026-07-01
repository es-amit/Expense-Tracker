// import 'dart:convert';
// import 'dart:io';
//
// import 'package:google_generative_ai/google_generative_ai.dart';
//
// import '../../../../receipt_scanner/domain/entities/scanned_receipt_entity.dart';
// import '../../../domain/entities/expense_category.dart';
//
// /// Sends the receipt image to Gemini Vision and parses the JSON response.
// class GeminiReceiptService {
//   GeminiReceiptService({required String apiKey})
//     : _model = GenerativeModel(model: 'gemini-3.5-flash', apiKey: apiKey);
//
//   final GenerativeModel _model;
//
//   static const _prompt = '''
// You are a receipt parser. Analyze the provided receipt image and extract the following fields.
// Return ONLY a valid JSON object — no markdown, no explanation, no code blocks.
//
// JSON schema:
// {
//   "merchantName": "<string or null>",
//   "amount": <number or null>,
//   "category": "<food|shopping|travel|utilities|entertainment|others or null>",
//   "transactionDate": "<YYYY-MM-DD or null>"
// }
//
// Category mapping rules:
// - food: restaurants, cafes, grocery stores, food delivery
// - shopping: retail, clothing, electronics, online stores
// - travel: airlines, hotels, fuel, transport, taxi, ride-share
// - utilities: electricity, water, internet, phone bills, subscriptions
// - entertainment: movies, games, events, streaming services
// - others: anything that does not fit above
//
// If a field cannot be determined from the image, use null.
// ''';
//
//   Future<ScannedReceiptEntity> extractReceiptData(File imageFile) async {
//     final imageBytes = await imageFile.readAsBytes();
//     final mimeType = _mimeTypeFromPath(imageFile.path);
//
//     final content = [
//       Content.multi([TextPart(_prompt), DataPart(mimeType, imageBytes)]),
//     ];
//
//     final response = await _model.generateContent(content);
//     final rawText = response.text ?? '';
//
//     return _parseResponse(rawText);
//   }
//
//   ScannedReceiptEntity _parseResponse(String rawText) {
//     // Strip any markdown code fences Gemini may add despite instructions
//     final cleaned = rawText
//         .replaceAll(RegExp(r'```json\s*'), '')
//         .replaceAll(RegExp(r'```\s*'), '')
//         .trim();
//
//     final Map<String, dynamic> json =
//         jsonDecode(cleaned) as Map<String, dynamic>;
//
//     final double? amount = switch (json['amount']) {
//       final num n => n.toDouble(),
//       _ => null,
//     };
//
//     final DateTime? date = switch (json['transactionDate']) {
//       final String s => DateTime.tryParse(s),
//       _ => null,
//     };
//
//     final ExpenseCategory? category = switch (json['category']) {
//       final String s => ExpenseCategoryExtension.fromValue(
//         s.toLowerCase().trim(),
//       ),
//       _ => null,
//     };
//
//     return ScannedReceiptEntity(
//       merchantName: json['merchantName'] as String?,
//       amount: amount,
//       category: category,
//       transactionDate: date,
//     );
//   }
//
//   String _mimeTypeFromPath(String path) {
//     final ext = path.split('.').last.toLowerCase();
//     return switch (ext) {
//       'jpg' || 'jpeg' => 'image/jpeg',
//       'png' => 'image/png',
//       'webp' => 'image/webp',
//       'heic' => 'image/heic',
//       _ => 'image/jpeg',
//     };
//   }
// }
