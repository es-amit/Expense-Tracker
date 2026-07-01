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

  static const insightGeneratePrompt = '''
    You are a receipt parser. Analyze the provided receipt image and extract the following fields.
    Return ONLY a valid JSON object — no markdown, no explanation, no code blocks.
    
    JSON schema:
    {
      "merchantName": "<string or null>",
      "amount": <number or null>,
      "category": "<food|shopping|travel|utilities|entertainment|others or null>",
      "transactionDate": "<YYYY-MM-DD or null>"
    }
    
    Category mapping rules:
    - food: restaurants, cafes, grocery stores, food delivery
    - shopping: retail, clothing, electronics, online stores
    - travel: airlines, hotels, fuel, transport, taxi, ride-share
    - utilities: electricity, water, internet, phone bills, subscriptions
    - entertainment: movies, games, events, streaming services
    - others: anything that does not fit above
    
    If a field cannot be determined from the image, use null.
    ''';
}
