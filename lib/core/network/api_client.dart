import 'package:dfx_app/core/network/interceptors/auth_interceptor.dart';
import 'package:dfx_app/core/network/interceptors/logging_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:dfx_app/core/constants/api_endpoints.dart';

class ApiClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  Dio get dio => _dio;

  ApiClient() {
    // Thêm interceptors
    _dio.interceptors.add(LoggingInterceptor());
    _dio.interceptors.add(AuthInterceptor());
  }
}
