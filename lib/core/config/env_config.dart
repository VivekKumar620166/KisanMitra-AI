class AgriEnvConfig {
  AgriEnvConfig._();

  static const String geminiEndpoint = String.fromEnvironment(
    'GEMINI_REST_ENDPOINT',
    defaultValue: 'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent',
  );

  static const String geminiApiKey = String.fromEnvironment('GEMINI_API_KEY', defaultValue: '');
  static const String syncEndpoint = String.fromEnvironment('KISAN_SYNC_ENDPOINT', defaultValue: '');
  static const Duration apiTimeout = Duration(seconds: 8);
}
