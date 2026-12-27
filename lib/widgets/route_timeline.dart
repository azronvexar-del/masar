import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/metro_controller.dart';
import '../location.dart';
import '../controllers/settings_controller.dart';

class RouteTimelineWidget extends StatelessWidget {
  final MetroController controller;

  const RouteTimelineWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final settings = Get.find<SettingsController>();
    return Obx(() {
      if (!controller.hasCalculated.value || controller.route.isEmpty) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Theme.of(context).dividerColor),
          ),
          child: Column(
            children: [
              Icon(Icons.directions_subway_outlined, size: 56, color: Colors.grey.shade300),
              const SizedBox(height: 12),
              Text(
                settings.t('Select Start & End Stations', 'اختر محطة البداية والوصول'),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                settings.t('Route timeline & price breakdown will appear here', 'الطريق والسعر هيظهروا هنا'),
                style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      }

      final routeList = controller.route;

      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Title
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.alt_route_rounded, color: Colors.red),
                    const SizedBox(width: 8),
                    Text(
                      settings.t('Route Summary', 'ملخص الرحلة'),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${controller.numberOfStops.value} ${settings.t('Stops', 'وقفة')}',
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Summary Metric Badges Grid
            Row(
              children: [
                _buildMetricCard(
                  icon: Icons.timer_outlined,
                  color: Colors.blue,
                  value: '~${controller.time.value} min',
                  label: settings.t('Duration', 'المدة'),
                ),
                const SizedBox(width: 8),
                _buildMetricCard(
                  icon: Icons.confirmation_number_outlined,
                  color: Colors.green,
                  value: '${controller.price.value} EGP',
                  label: settings.t('Ticket', 'التذكرة'),
                ),
                const SizedBox(width: 8),
                _buildMetricCard(
                  icon: Icons.alt_route,
                  color: controller.transfersCount > 0 ? Colors.orange : Colors.grey,
                  value: '${controller.transfersCount}',
                  label: settings.t('Transfers', 'التبديلات'),
                ),
              ],
            ),

            const Divider(height: 30, thickness: 1),

            Text(
              settings.t('Station Steps:', 'محطات الطريق:'),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),

            const SizedBox(height: 12),

            // Step-by-Step Visual Timeline
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: routeList.length,
              itemBuilder: (context, index) {
                final step = routeList[index];
                final isFirst = index == 0;
                final isLast = index == routeList.length - 1;

                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Timeline indicator column
                      SizedBox(
                        width: 36,
                        child: Column(
                          children: [
                            // Top line segment
                            Expanded(
                              child: Container(
                                width: 3,
                                color: isFirst ? Colors.transparent : step.lineColor,
                              ),
                            ),
                            // Dot / Node
                            Container(
                              width: step.isTransfer ? 18 : 12,
                              height: step.isTransfer ? 18 : 12,
                              decoration: BoxDecoration(
                                color: step.isTransfer
                                    ? Colors.orange
                                    : (isFirst || isLast ? Colors.black : step.lineColor),
                                shape: BoxShape.circle,
                                border: step.isTransfer
                                    ? Border.all(color: Theme.of(context).cardColor, width: 3)
                                    : null,
                                boxShadow: isFirst || isLast || step.isTransfer
                                    ? [
                                        BoxShadow(
                                          color: step.lineColor.withValues(alpha: 0.4),
                                          blurRadius: 6,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: step.isTransfer
                                  ? const Icon(Icons.swap_horiz, size: 10, color: Colors.white)
                                  : null,
                            ),
                            // Bottom line segment
                            Expanded(
                              child: Container(
                                width: 3,
                                color: isLast ? Colors.transparent : step.lineColor,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Station Content Box
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isFirst || isLast
                                ? Colors.grey.shade100
                                : (step.isTransfer ? Colors.orange.shade50 : Colors.white),
                            borderRadius: BorderRadius.circular(12),
                            border: step.isTransfer
                                ? Border.all(color: Colors.orange.shade200)
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            settings.stationName(step.name),
                                            style: TextStyle(
                                              fontSize: (isFirst || isLast) ? 15 : 14,
                                              fontWeight: (isFirst || isLast || step.isTransfer)
                                                  ? FontWeight.bold
                                                  : FontWeight.w500,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface,
                                            ),
                                          ),
                                        ),
                                        if (isFirst) ...[
                                          const SizedBox(width: 6),
                                          _buildBadge(settings.t('START', 'البداية'), Colors.black),
                                        ],
                                        if (isLast) ...[
                                          const SizedBox(width: 6),
                                          _buildBadge(settings.t('END', 'الوصول'), Colors.red),
                                        ],
                                      ],
                                    ),
                                    if (step.isTransfer && step.transferNotice != null) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        '🔄 ${_notice(settings, step.transferNotice!)}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.orange.shade900,
                                        ),
                                      ),
                                    ],
                                    if (step.direction != null) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        '🚇 ${_direction(settings, step.direction!)}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: step.isTransfer
                                              ? Colors.orange.shade900
                                              : step.lineColor,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: EdgeInsets.zero,
                                icon: const Icon(Icons.location_on_outlined,
                                    size: 18, color: Colors.grey),
                                onPressed: () => openStationLocation(step.name),
                                tooltip: 'Location',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
    });
  }

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required Color color,
    required String value,
    required String label,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: color,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _notice(SettingsController settings, String notice) {
  if (!settings.arabic.value) return notice;
  // "Transfer to Line 3 at Nasser" / "Change trains at Kit Kat for the branch"
  final transfer = RegExp(r'Transfer to (Line \d) at (.+)').firstMatch(notice);
  if (transfer != null) {
    return 'بدّل إلى ${settings.lineName(transfer.group(1)!)} في ${settings.stationName(transfer.group(2)!)}';
  }
  final change = RegExp(r'Change trains at (.+) for the branch').firstMatch(notice);
  if (change != null) {
    return 'غيّر القطار في ${settings.stationName(change.group(1)!)} لفرع جامعة القاهرة';
  }
  return notice;
}

String _direction(SettingsController settings, String direction) {
  // "Line 1 towards New El-Marg"
  final match = RegExp(r'(Line \d) towards (.+)').firstMatch(direction);
  if (match == null) return 'Board $direction';
  if (!settings.arabic.value) return 'Board $direction';
  return 'اركب ${settings.lineName(match.group(1)!)} اتجاه ${settings.stationName(match.group(2)!)}';
}
