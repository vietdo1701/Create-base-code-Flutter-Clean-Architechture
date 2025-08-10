// ignore_for_file: avoid_print

import 'package:dio/dio.dart';

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _printRequestLog(options);
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _printResponseLog(response);
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _printErrorLog(err);
    super.onError(err, handler);
  }

  void _printRequestLog(RequestOptions options) {
    final log =
        '''
-------------------------------------------------
▶︎ URL Request: 
${options.uri}

▶︎ Method:
${options.method}

▶︎ Header:
${_formatHeaders(options.headers)}

▶︎ Body:
${options.data ?? '{}'}
-------------------------------------------------
''';
    print(log);
  }

  void _printResponseLog(Response response) {
    final log =
        '''
-------------------------------------------------
▶︎ Response for: 
${response.requestOptions.uri}

▶︎ Status Code:
${response.statusCode}

▶︎ Data Response:
${response.data}
-------------------------------------------------
''';
    print(log);
  }

  void _printErrorLog(DioException err) {
    final log =
        '''
-------------------------------------------------
⚠️ ERROR for: 
${err.requestOptions.uri}

▶︎ Status Code:
${err.response?.statusCode ?? 'N/A'}

▶︎ Error Message:
${err.message}

▶︎ Response Data:
${err.response?.data ?? '{}'}
-------------------------------------------------
''';
    print(log);
  }

  String _formatHeaders(Map<String, dynamic> headers) {
    return headers.entries.map((e) => '${e.key}: ${e.value}').join('\n');
  }
}
