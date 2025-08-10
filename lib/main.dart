import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:dfx_app/core/di/service_locator.dart';
import 'package:dfx_app/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load env trước khi khởi tạo DI
  await dotenv.load(fileName: '.env');

  setupLocator(); // DI sẽ dùng AppConfig.baseUrl
  runApp(const MyApp());
}
