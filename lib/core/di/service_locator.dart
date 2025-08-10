import 'package:dfx_app/core/auth/token_manager.dart';
import 'package:get_it/get_it.dart';
import 'package:dfx_app/core/constants/app_config.dart';
import 'package:dfx_app/core/network/api_client.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Đăng ký ApiClient
  final apiClient = ApiClient()..dio.options.baseUrl = AppConfig.baseUrl;

  // Chỉ thêm header Authorization nếu có API Key
  if (AppConfig.apiKey.isNotEmpty) {
    apiClient.dio.options.headers['Authorization'] = AppConfig.apiKey;
  }

  // Đăng ký TokenManager singleton
  getIt.registerSingleton<TokenManager>(TokenManager());

  getIt.registerSingleton<ApiClient>(apiClient);
}
