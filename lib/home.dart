import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/metro_controller.dart';
import 'controllers/settings_controller.dart';
import 'location.dart';
import 'widgets/station_selector_card.dart';
import 'widgets/route_timeline.dart';
import 'widgets/metro_lines_sheet.dart';
import 'pages/instructions_page.dart';

class Home extends StatelessWidget {
  Home({super.key});

  final MetroController controller = Get.put(MetroController());

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return Obx(() => Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        titleSpacing: 12,
        backgroundColor: const Color(0xFF072054),
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('images/masar_icon.png'),
                ),
                const SizedBox(width: 8),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    children: [
                      TextSpan(text: 'مسار ', style: TextStyle(color: Colors.white)),
                      TextSpan(text: 'MASAR', style: TextStyle(color: Color(0xFFE53935), fontSize: 17, letterSpacing: 1)),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: settings.toggleLanguage,
                  child: Text(
                    settings.arabic.value ? 'EN' : 'عربي',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                IconButton(
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                  visualDensity: VisualDensity.compact,
                  onPressed: settings.toggleDarkMode,
                  icon: Icon(
                    settings.darkMode.value
                        ? Icons.light_mode_rounded
                        : Icons.dark_mode_rounded,
                    color: Colors.white,
                  ),
                  tooltip: settings.t('Dark / Light', 'دارك / لايت'),
                ),
                IconButton(
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => Get.to(() => const InstructionsPage()),
                  icon: const Icon(Icons.gavel_rounded, color: Colors.white),
                  tooltip: 'التعليمات والغرامات',
                ),
                IconButton(
                  padding: const EdgeInsets.all(6),
                  constraints: const BoxConstraints(minWidth: 38, minHeight: 38),
                  visualDensity: VisualDensity.compact,
                  onPressed: () => showMetroLinesSheet(context, controller),
                  icon: const Icon(Icons.map_rounded, color: Colors.white),
                  tooltip: settings.t('Explore Lines', 'استكشف الخطوط'),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 12),

            // Station Selector Card
            StationSelectorCard(controller: controller),

            // Primary Find Route Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF072054),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                  ),
                  onPressed: () => controller.calculateRoute(),
                  icon: const Icon(Icons.directions_subway_rounded, color: Colors.white, size: 22),
                  label: Text(
                    settings.t('Find Route & Fares', 'ابحث عن الطريق والسعر'),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),

            // Visual Step-by-Step Route Timeline
            RouteTimelineWidget(controller: controller),

            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE53935),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 2,
            ),
            onPressed: () => findNearestStation(context, controller),
            icon: const Icon(Icons.my_location_rounded, color: Colors.white, size: 22),
            label: Text(
              settings.t('Find Nearest Metro Station 📍', 'أقرب محطة مترو ليك 📍'),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    ));
  }
}
