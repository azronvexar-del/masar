import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/metro_controller.dart';
import '../location.dart';
import '../controllers/settings_controller.dart';
import '../metro/line.dart';

class StationSelectorCard extends StatelessWidget {
  final MetroController controller;

  const StationSelectorCard({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    // Each DropdownMenu needs its OWN entry list: sharing one list
    // reuses the same entry widgets (and their ink GlobalKeys) in both
    // menus, which throws "GlobalKey used multiple times".
    List<DropdownMenuEntry<String>> makeEntries() => allStations
        .map((station) => DropdownMenuEntry<String>(
              value: station,
              label: settings.stationName(station),
            ))
        .toList();
    final startEntries = makeEntries();
    final endEntries = makeEntries();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          // From Field
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.trip_origin, color: Colors.red, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      settings.t('STARTING STATION', 'محطة البداية'),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    GetBuilder<MetroController>(
                      builder: (ctrl) => DropdownMenu<String>(
                        controller: ctrl.startController,
                        requestFocusOnTap: true,
                        expandedInsets: EdgeInsets.zero,
                        menuHeight: 220,
                        enableFilter: true,
                        enableSearch: true,
                        hintText: settings.t('Select Start Station', 'اختر محطة البداية'),
                        inputDecorationTheme: InputDecorationTheme(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.red, width: 2),
                          ),
                        ),
                        dropdownMenuEntries: startEntries,
                        onSelected: (val) {
                          if (val != null) {
                            ctrl.setStartStation(val);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GetBuilder<MetroController>(
                builder: (ctrl) => IconButton(
                  onPressed: () => openStationLocation(ctrl.startController.text),
                  icon: const Icon(Icons.map_outlined, color: Colors.red),
                  tooltip: 'View on Maps',
                ),
              ),
            ],
          ),

          // Central Swap Row
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 1,
                    color: Colors.grey.shade200,
                  ),
                ),
                InkWell(
                  onTap: () => controller.swapStations(),
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF072054),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.swap_vert_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 1,
                    color: Colors.grey.shade200,
                  ),
                ),
              ],
            ),
          ),

          // To Field
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.05),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.location_on, color: Colors.black87, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      settings.t('DESTINATION STATION', 'محطة الوصول'),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    GetBuilder<MetroController>(
                      builder: (ctrl) => DropdownMenu<String>(
                        controller: ctrl.endController,
                        requestFocusOnTap: true,
                        expandedInsets: EdgeInsets.zero,
                        menuHeight: 220,
                        enableFilter: true,
                        enableSearch: true,
                        hintText: settings.t('Select End Station', 'اختر محطة الوصول'),
                        inputDecorationTheme: InputDecorationTheme(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.black, width: 2),
                          ),
                        ),
                        dropdownMenuEntries: endEntries,
                        onSelected: (val) {
                          if (val != null) {
                            ctrl.setEndStation(val);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GetBuilder<MetroController>(
                builder: (ctrl) => IconButton(
                  onPressed: () => openStationLocation(ctrl.endController.text),
                  icon: const Icon(Icons.map_outlined, color: Colors.black87),
                  tooltip: 'View on Maps',
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Action Row (Clear + Nearest Station)
          Row(
            children: [
              TextButton.icon(
                onPressed: () => controller.clearSelections(),
                icon: const Icon(Icons.refresh_rounded, size: 18, color: Colors.grey),
                label: Text(settings.t('Clear', 'مسح'), style: const TextStyle(color: Colors.grey)),
              ),
              const Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE53935),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () => findNearestStation(context, controller),
                icon: const Icon(Icons.my_location, size: 18),
                label: Text(settings.t('GPS Nearest', 'أقرب محطة'), style: const TextStyle(fontSize: 13)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
