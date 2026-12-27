import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../metro/line.dart';
import '../controllers/metro_controller.dart';

void showMetroLinesSheet(BuildContext context, MetroController controller) {
  Get.bottomSheet(
    DefaultTabController(
      length: 3,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.75,
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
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
            const Text(
              'Cairo Metro Network Lines 🚇',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                dividerColor: Colors.transparent,
                indicator: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                labelColor: Colors.white,
                unselectedLabelColor: Colors.black87,
                labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                tabs: [
                  Tab(text: 'Line 1 (Blue)'),
                  Tab(text: 'Line 2 (Red)'),
                  Tab(text: 'Line 3 (Green)'),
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
      const Padding(
        padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
        child: Text(
          'Cairo University branch (splits at Kit Kat)',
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
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          station,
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
