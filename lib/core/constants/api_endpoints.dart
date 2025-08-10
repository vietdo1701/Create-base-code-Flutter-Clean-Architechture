import 'package:dfx_app/core/constants/app_config.dart';

abstract class ApiEndpoints {
  static String get baseUrl => AppConfig.baseUrl;

  //auth
  static String get login => '$baseUrl/auth/login';
  static String get forgotPassword => '$baseUrl/auth/forgot-password';
  // Các endpoints khác...
}
