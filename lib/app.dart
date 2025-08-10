import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:dfx_app/core/routing/app_router.dart';
import 'package:dfx_app/core/shared/styles/themes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // routerConfig: appRouter, // Từ core/routing/app_router.dart
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme, // Theme từ core/shared/styles/themes.dart
      darkTheme: AppThemes.darkTheme,
    );
  }
}
