import 'package:flutter/material.dart';
import 'package:metro_app/controllers/settings_controller.dart';
import 'package:metro_app/pages/splash_page.dart';
import 'package:metro_app/theme/app_theme.dart';
import 'package:get/get.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = Get.put(SettingsController());
  await settings.load();
  runApp(const MetroApp());
}

class MetroApp extends StatelessWidget {
  const MetroApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return Obx(
      () => GetMaterialApp(
        title: 'مسار | MASAR',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: settings.darkMode.value ? ThemeMode.dark : ThemeMode.light,
        builder: (context, child) => Directionality(
          textDirection:
              settings.arabic.value ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        ),
        home: const SplashPage(),
      ),
    );
  }
}
