import 'package:flutter_test/flutter_test.dart';
import 'package:metro_app/metro/line.dart';
import 'package:metro_app/metro/route_finder.dart';

void main() {
  group('findRoute', () {
    test('direct trip on one line counts stops, not stations', () {
      final route = findRoute('Helwan', 'New El-Marg')!;
      expect(route.stops, 34);
      expect(route.transfers, 0);
      expect(route.ticketPrice, 20);
      expect(route.steps.first.direction, 'Line 1 towards New El-Marg');
    });

    test('Line 1 to Line 3 branch needs two changes and works', () {
      // This trip returned "No route found" before the graph rewrite.
      final route = findRoute('Maadi', 'Wadi El-Nile')!;
      expect(route.stops, 14);
      expect(route.transfers, 2);
      expect(route.ticketPrice, 12);
      expect(route.steps.last.name, 'Wadi El-Nile');
    });

    test('branch to Line 3 main line works', () {
      final route = findRoute('Wadi El-Nile', 'Abbassia')!;
      expect(route.stops, 10);
      expect(route.transfers, 1);
    });

    test('Rod El-Farag is not treated as an interchange', () {
      // Same name on Line 2 and Line 3, but different stations.
      final route = findRoute('Rod El-Farag', 'Imbaba')!;
      expect(route.stops, 4);
      expect(route.transfers, 0);
    });

    test('short trip stays in the cheapest fare band', () {
      final route = findRoute('Sadat', 'Attaba')!;
      expect(route.stops, 2);
      expect(route.ticketPrice, 10);
    });

    test('unknown station returns null', () {
      expect(findRoute('Nowhere', 'Sadat'), isNull);
    });

    test('every station pair is reachable', () {
      for (final start in allStations) {
        for (final end in allStations) {
          if (start == end) continue;
          final route = findRoute(start, end);
          expect(route, isNotNull, reason: '$start -> $end');
          expect(route!.steps.last.name, end, reason: '$start -> $end');
        }
      }
    });
  });
}
