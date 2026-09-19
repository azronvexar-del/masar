import 'package:flutter/material.dart';
import 'package:metro_app/home.dart';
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
      title: 'Cairo Metro Navigator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: Home(),
    );
  }
}
