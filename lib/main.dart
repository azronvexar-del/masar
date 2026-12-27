import 'package:flutter/material.dart';
import 'package:metro_app/pages/splash_page.dart';
import 'package:metro_app/theme/app_theme.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MetroApp());
}

class MetroApp extends StatelessWidget {
  const MetroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'مسار | MASAR',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashPage(),
    );
  }
}
