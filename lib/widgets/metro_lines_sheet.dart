import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../metro/line.dart';
import '../controllers/metro_controller.dart';
import '../controllers/settings_controller.dart';

void showMetroLinesSheet(BuildContext context, MetroController controller) {
  final settings = Get.find<SettingsController>();
  Get.bottomSheet(
    DefaultTabController(
      length: 3,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              settings.t('Cairo Metro Network Lines 🚇', 'خطوط مترو القاهرة 🚇'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                indicator: const BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Theme.of(context).colorScheme.onSurface,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                tabs: [
                  Tab(text: settings.t('Line 1 (Blue)', 'الخط الأول (أزرق)')),
                  Tab(text: settings.t('Line 2 (Red)', 'الخط الثاني (أحمر)')),
                  Tab(text: settings.t('Line 3 (Green)', 'الخط الثالث (أخضر)')),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                children: [
                  _buildLineList(context, controller, line1, const Color(0xFF1565C0)),
                  _buildLineList(context, controller, line2, const Color(0xFFE53935)),
                  _buildLine3List(context, controller),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    isScrollControlled: true,
  );
}

Widget _buildLineList(
  BuildContext context,
  MetroController controller,
  List<String> stations,
  Color lineColor,
) {
  return ListView.separated(
    padding: const EdgeInsets.symmetric(vertical: 8),
    itemCount: stations.length,
    separatorBuilder: (context, index) => const Divider(height: 1, indent: 40),
    itemBuilder: (context, index) =>
        _stationTile(controller, stations[index], index + 1, lineColor),
  );
}

/// Line 3 tab: main line plus the Cairo University branch that
/// splits off at Kit Kat.
Widget _buildLine3List(BuildContext context, MetroController controller) {
  const green = Color(0xFF43A047);
  return ListView(
    padding: const EdgeInsets.symmetric(vertical: 8),
    children: [
      for (var i = 0; i < line3.length; i++) ...[
        _stationTile(controller, line3[i], i + 1, green),
        if (i != line3.length - 1) const Divider(height: 1, indent: 40),
      ],
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
        child: Text(
          Get.find<SettingsController>().t('Cairo University branch (splits at Kit Kat)', 'فرع جامعة القاهرة (بيتفرع من الكيت كات)'),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: green,
          ),
        ),
      ),
      for (var i = 0; i < line3CairoUniversityBranch.length; i++) ...[
        _stationTile(controller, line3CairoUniversityBranch[i], i + 1, green),
        if (i != line3CairoUniversityBranch.length - 1)
          const Divider(height: 1, indent: 40),
      ],
    ],
  );
}

Widget _stationTile(
  MetroController controller,
  String station,
  int number,
  Color lineColor,
) {
  return ListTile(
        leading: Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: lineColor,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            '$number',
            style: const TextStyle(
              color: Theme.of(context).cardColor,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          Get.find<SettingsController>().stationName(station),
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        trailing: Wrap(
          spacing: 4,
          children: [
            IconButton(
              icon: const Icon(Icons.trip_origin, size: 18, color: Colors.black54),
              tooltip: 'Set Start',
              onPressed: () {
                controller.setStartStation(station);
                Get.back();
              },
            ),
            IconButton(
              icon: const Icon(Icons.location_on, size: 18, color: Colors.red),
              tooltip: 'Set End',
              onPressed: () {
                controller.setEndStation(station);
                Get.back();
              },
            ),
          ],
        ),
  );
}
