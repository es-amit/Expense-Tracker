/// App-level configuration constants.
/// Replace [geminiApiKey] with your actual key from https://aistudio.google.com/
class AppConfig {
  AppConfig._();

  /// AI
  // ignore: do_not_use_environment
  static const geminiApiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '',
  );

  static const geminiModel = 'gemini-3.5-flash';

  // Receipt Generate prompt from image
  static const receiptGeneratePrompt = '''
    You are a receipt parser. Analyze the provided receipt image and extract the following fields.
    Return ONLY a valid JSON object — no markdown, no explanation, no code blocks.
    
    JSON schema:
    {
      "is_receipt": <true|false>,
      "merchant_name": "<string or null>",
      "amount": <number or null>,
      "category": "<food|shopping|travel|utilities|entertainment|others or null>",
      "transaction_date": "<YYYY-MM-DD or null>"
    }

    Category mapping rules:
    - food: restaurants, cafes, grocery stores, food delivery
    - shopping: retail, clothing, electronics, online stores
    - travel: airlines, hotels, fuel, transport, taxi, ride-share
    - utilities: electricity, water, internet, phone bills, subscriptions
    - entertainment: movies, games, events, streaming services
    - others: anything that does not fit above

    Set "is_receipt" to false if the image is not a receipt, invoice, or bill
    (for example a random photo, screenshot, or unrelated document). When
    "is_receipt" is false, set every other field to null.

    If a field cannot be determined from the image, use null.
    ''';

  /// Spending insight prompt — [expensesSummary] is a newline-separated
  /// list of "category: $amount at merchant on date" lines.
  static String buildSpendingInsightPrompt(String expensesSummary) {
    return '''
    You are a personal finance assistant. Analyze the following list of
    expenses and produce a short, friendly spending insight.
    Return ONLY a valid JSON object — no markdown, no explanation, no code blocks.

    Expenses:
    $expensesSummary

    JSON schema:
    {
      "summary": "<one or two sentence overview of the spending pattern>",
      "highlights": ["<short highlight 1>", "<short highlight 2>", "..."]
    }

    Keep the summary and highlights concise, specific to the numbers given,
    and written in a friendly, non-judgmental tone. If the expense list is
    empty, set "summary" to "Not enough data yet." and "highlights" to [].
    ''';
  }
}
