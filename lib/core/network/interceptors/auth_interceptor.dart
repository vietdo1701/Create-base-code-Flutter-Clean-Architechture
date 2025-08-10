import 'package:dio/dio.dart';
import 'package:dfx_app/core/auth/token_manager.dart';
import 'package:dfx_app/core/constants/api_endpoints.dart';

class AuthInterceptor extends Interceptor {
  final TokenManager _tokenManager = TokenManager();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Chỉ thêm token nếu có và không phải là API public
    if (_tokenManager.hasToken && !_isPublicAPI(options.path)) {
      options.headers['Authorization'] = 'Bearer ${_tokenManager.token}';
    }
    super.onRequest(options, handler);
  }

  bool _isPublicAPI(String path) {
    // Danh sách các API public không cần token
    final publicAPIs = [
      ApiEndpoints.login,
      ApiEndpoints.forgotPassword,
      // Thêm các endpoint public khác nếu cần
    ];

    return publicAPIs.any(
      (api) => path.contains(api.replaceAll(ApiEndpoints.baseUrl, '')),
    );
  }
}
