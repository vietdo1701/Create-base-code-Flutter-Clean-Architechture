import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  // ------ Cấu hình chính ------
  static String get baseUrl =>
      dotenv.get('BASE_URL', fallback: _defaultBaseUrl);

  static String get apiKey => dotenv.get('API_KEY', fallback: '');

  static bool get isDebug => dotenv.get('DEBUG', fallback: 'true') == 'true';

  // ------ Cấu hình optional ------
  static String? get googleMapsKey => dotenv.get('GOOGLE_MAPS_KEY').isEmpty
      ? null
      : dotenv.get('GOOGLE_MAPS_KEY');

  static String? get sentryDsn =>
      dotenv.get('SENTRY_DSN').isEmpty ? null : dotenv.get('SENTRY_DSN');

  // ------ Fallback mặc định ------
  static String get _defaultBaseUrl => dotenv.get('ENV') == 'prod'
      ? 'https://api.yourdomain.com' // Fallback production
      : 'http://204.48.26.112:3000'; // Fallback development
}
