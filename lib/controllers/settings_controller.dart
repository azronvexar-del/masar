import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../metro/station_names_ar.dart';

/// App-wide language (Arabic/English) and theme (dark/light) settings.
/// Both choices are saved on the device and restored on launch.
class SettingsController extends GetxController {
  final RxBool darkMode = false.obs;
  final RxBool arabic = false.obs;

  static const _darkKey = 'masar_dark_mode';
  static const _arabicKey = 'masar_arabic';

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    darkMode.value = prefs.getBool(_darkKey) ?? false;
    arabic.value = prefs.getBool(_arabicKey) ?? false;
  }

  Future<void> toggleDarkMode() async {
    darkMode.value = !darkMode.value;
    Get.changeThemeMode(darkMode.value ? ThemeMode.dark : ThemeMode.light);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkKey, darkMode.value);
  }

  Future<void> toggleLanguage() async {
    arabic.value = !arabic.value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_arabicKey, arabic.value);
  }

  /// Pick the string for the current language.
  String t(String english, String arabicText) =>
      arabic.value ? arabicText : english;

  /// Station name in the current language.
  String stationName(String englishName) =>
      arabic.value ? (stationNamesAr[englishName] ?? englishName) : englishName;

  /// "Line 1" -> "الخط الأول" in Arabic mode.
  String lineName(String englishName) {
    if (!arabic.value) return englishName;
    switch (englishName) {
      case 'Line 1':
        return 'الخط الأول';
      case 'Line 2':
        return 'الخط الثاني';
      case 'Line 3':
        return 'الخط الثالث';
      default:
        return englishName;
    }
  }
}
