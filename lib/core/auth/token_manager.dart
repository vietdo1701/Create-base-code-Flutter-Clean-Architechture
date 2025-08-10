import 'package:flutter/foundation.dart';

enum TokenType {
  normal("normal"),
  haveToSetNewPassword("haveToRessetPassword"),
  loginWithPassword("loginWithPassword"),
  patientRegisted("patient-registed"),
  patientNotRegistered("patientNotRegistered");

  final String value;
  const TokenType(this.value);
}

class TokenManager {
  static final TokenManager _instance = TokenManager._internal();
  factory TokenManager() => _instance;
  TokenManager._internal();

  String? _token;
  TokenType? _tokenType;

  // Getter
  String? get token => _token;
  TokenType? get tokenType => _tokenType;
  bool get hasToken => _token != null;

  // Setter
  void setToken(String token, TokenType type) {
    _token = token;
    _tokenType = type;
    _printTokenInfo();
  }

  void clearToken() {
    _token = null;
    _tokenType = null;
    if (kDebugMode) print('🗑 Token cleared');
  }

  void _printTokenInfo() {
    if (kDebugMode) {
      print('''
🔐 Token Updated
- Type: ${_tokenType?.value}
- Token: ${_token?.substring(0, 15)}...${_token?.substring(_token!.length - 5)}
''');
    }
  }
}
