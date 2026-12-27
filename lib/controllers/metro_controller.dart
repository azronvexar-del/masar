import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../metro/line.dart';
import '../metro/route_finder.dart';
import '../metro/station_names_ar.dart';
import 'settings_controller.dart';

export '../metro/route_finder.dart' show StationStep;

class MetroController extends GetxController {
  final TextEditingController startController = TextEditingController();
  final TextEditingController endController = TextEditingController();

  final RxInt time = 0.obs;

  /// Stops travelled (not counting the boarding station).
  final RxInt numberOfStops = 0.obs;
  final RxInt price = 0.obs;
  final RxList<StationStep> route = <StationStep>[].obs;
  final RxBool hasCalculated = false.obs;

  late final List<DropdownMenuEntry<String>> dropdownEntries;

  // Real Cairo Metro line colours.
  static const Color line1Color = Color(0xFF1565C0); // Blue
  static const Color line2Color = Color(0xFFE53935); // Red
  static const Color line3Color = Color(0xFF43A047); // Green

  int get transfersCount => route.where((s) => s.isTransfer).length;

  static List<String> getStationLines(String station) {
    List<String> lines = [];
    if (line1.contains(station)) lines.add('Line 1');
    if (line2.contains(station)) lines.add('Line 2');
    if (line3.contains(station) || line3CairoUniversityBranch.contains(station)) {
      lines.add('Line 3');
    }
    return lines;
  }

  @override
  void onInit() {
    super.onInit();
    // Pre-cache dropdown menu items for ultra-fast UI rendering
    dropdownEntries = allStations
        .map((station) => DropdownMenuEntry<String>(
              value: station,
              label: station,
            ))
        .toList();
  }

  String _displayName(String station) {
    if (Get.isRegistered<SettingsController>()) {
      return Get.find<SettingsController>().stationName(station);
    }
    return station;
  }

  void setStartStation(String station) {
    startController.text = _displayName(station);
    update();
    if (startController.text.isNotEmpty && endController.text.isNotEmpty) {
      calculateRoute();
    }
  }

  void setEndStation(String station) {
    endController.text = _displayName(station);
    update();
    if (startController.text.isNotEmpty && endController.text.isNotEmpty) {
      calculateRoute();
    }
  }

  void swapStations() {
    final temp = startController.text;
    startController.text = endController.text;
    endController.text = temp;
    update();

    if (startController.text.isNotEmpty && endController.text.isNotEmpty) {
      calculateRoute();
    }
  }

  void clearSelections() {
    startController.clear();
    endController.clear();
    time.value = 0;
    numberOfStops.value = 0;
    price.value = 0;
    route.clear();
    hasCalculated.value = false;
  }

  /// Matches typed text to a real station name, ignoring case and
  /// extra spaces. Returns null when there is no such station.
  String? _canonicalStation(String text) {
    final cleaned = text.trim().toLowerCase();
    for (final station in allStations) {
      if (station.toLowerCase() == cleaned) return station;
      if (stationNamesAr[station] == text.trim()) return station;
    }
    return null;
  }

  void _showNotice(String title, String message, Color color) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: color,
      colorText: Colors.white,
      margin: const EdgeInsets.all(15),
      borderRadius: 10,
    );
  }

  void calculateRoute() {
    final startText = startController.text.trim();
    final endText = endController.text.trim();

    if (startText.isEmpty || endText.isEmpty) {
      _showNotice(
        'Notice',
        'Please select both start and end stations',
        Colors.redAccent,
      );
      return;
    }

    final start = _canonicalStation(startText);
    final end = _canonicalStation(endText);
    if (start == null || end == null) {
      _showNotice(
        'Notice',
        'Please choose the stations from the list',
        Colors.redAccent,
      );
      return;
    }
    startController.text = _displayName(start);
    endController.text = _displayName(end);

    if (start == end) {
      _showNotice(
        'Notice',
        'Start and End station are the same!',
        Colors.orangeAccent,
      );
      time.value = 0;
      numberOfStops.value = 0;
      price.value = 0;
      route.clear();
      hasCalculated.value = true;
      return;
    }

    final result = findRoute(start, end);
    if (result != null && result.steps.isNotEmpty) {
      route.assignAll(result.steps);
      numberOfStops.value = result.stops;
      time.value = result.estimatedMinutes;
      price.value = result.ticketPrice;
      hasCalculated.value = true;
    } else {
      _showNotice(
        'Error',
        'No route found between selected stations',
        Colors.red,
      );
    }
  }

  @override
  void onClose() {
    startController.dispose();
    endController.dispose();
    super.onClose();
  }
}
