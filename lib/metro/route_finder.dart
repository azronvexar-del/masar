import 'package:flutter/material.dart';
import 'line.dart';

/// One station on a calculated route.
class StationStep {
  final String name;
  final String lineName;
  final Color lineColor;
  final bool isTransfer;

  /// Shown at interchange stations, e.g. "Transfer to Line 2 at Sadat".
  final String? transferNotice;

  /// Boarding direction for the segment starting at this station,
  /// e.g. "Line 1 towards New El-Marg". Set on the first station and
  /// on every interchange station.
  final String? direction;

  const StationStep({
    required this.name,
    required this.lineName,
    required this.lineColor,
    this.isTransfer = false,
    this.transferNotice,
    this.direction,
  });
}

/// Result of a route calculation.
class MetroRoute {
  final List<StationStep> steps;

  /// Number of stops travelled (stations passed after boarding).
  /// This is what the ticket price is based on.
  final int stops;

  final int transfers;

  const MetroRoute({
    required this.steps,
    required this.stops,
    required this.transfers,
  });

  /// Rough ride time: about 2 minutes per stop plus about 5 minutes
  /// for every line change (walking + waiting).
  int get estimatedMinutes => stops * 2 + transfers * 5;

  /// Ticket price in EGP by number of stops
  /// (fare in force since 27 March 2026).
  int get ticketPrice {
    if (stops <= 9) return 10;
    if (stops <= 16) return 12;
    if (stops <= 23) return 15;
    return 20;
  }
}

class _Node {
  final String station;
  final int lineIndex;
  const _Node(this.station, this.lineIndex);

  @override
  bool operator ==(Object other) =>
      other is _Node && other.station == station && other.lineIndex == lineIndex;

  @override
  int get hashCode => Object.hash(station, lineIndex);
}

class _Cost implements Comparable<_Cost> {
  final int stops;
  final int transfers;
  const _Cost(this.stops, this.transfers);

  @override
  int compareTo(_Cost other) {
    final byStops = stops.compareTo(other.stops);
    return byStops != 0 ? byStops : transfers.compareTo(other.transfers);
  }

  bool operator <(_Cost other) => compareTo(other) < 0;
}

/// Finds the best route between two stations over the whole network.
///
/// The network is treated as a graph whose nodes are (station, line)
/// pairs, so trips with two or more line changes work — for example
/// Line 1 to the Line 3 Cairo University branch. The winner is the
/// route with the fewest stops, then the fewest transfers.
///
/// Returns null when either station is unknown.
MetroRoute? findRoute(String start, String end) {
  if (!allStations.contains(start) || !allStations.contains(end)) {
    return null;
  }
  if (start == end) {
    return const MetroRoute(steps: [], stops: 0, transfers: 0);
  }

  final dist = <_Node, _Cost>{};
  final previous = <_Node, _Node>{};
  final queue = <_Node>[];

  for (var i = 0; i < metroLines.length; i++) {
    if (metroLines[i].stations.contains(start)) {
      final node = _Node(start, i);
      dist[node] = const _Cost(0, 0);
      queue.add(node);
    }
  }

  _Node? target;
  while (queue.isNotEmpty) {
    queue.sort((a, b) => dist[a]!.compareTo(dist[b]!));
    final current = queue.removeAt(0);
    final currentCost = dist[current]!;

    if (current.station == end) {
      target = current;
      break;
    }

    final line = metroLines[current.lineIndex];
    final index = line.stations.indexOf(current.station);

    void relax(_Node next, _Cost cost) {
      final known = dist[next];
      if (known == null || cost < known) {
        dist[next] = cost;
        previous[next] = current;
        queue.add(next);
      }
    }

    // Ride one stop in either direction on the same line.
    for (final neighbourIndex in [index - 1, index + 1]) {
      if (neighbourIndex >= 0 && neighbourIndex < line.stations.length) {
        relax(
          _Node(line.stations[neighbourIndex], current.lineIndex),
          _Cost(currentCost.stops + 1, currentCost.transfers),
        );
      }
    }

    // Change line at a real interchange station.
    if (interchangeStations.contains(current.station)) {
      for (var i = 0; i < metroLines.length; i++) {
        if (i != current.lineIndex &&
            metroLines[i].stations.contains(current.station)) {
          relax(
            _Node(current.station, i),
            _Cost(currentCost.stops, currentCost.transfers + 1),
          );
        }
      }
    }
  }

  if (target == null) return null;

  // Rebuild the path from target back to the start.
  final path = <_Node>[];
  _Node? node = target;
  while (node != null) {
    path.add(node);
    node = previous[node];
  }
  final ordered = path.reversed.toList();

  // Collapse (station, line) nodes into display steps. A line change
  // shows up as two nodes with the same station name in a row.
  final steps = <StationStep>[];
  var transfers = 0;
  for (var i = 0; i < ordered.length; i++) {
    final current = ordered[i];
    final line = metroLines[current.lineIndex];
    final isLineChange =
        i > 0 && ordered[i - 1].station == current.station;
    if (isLineChange) {
      transfers++;
      // Mark the step already added for this station as the transfer,
      // with the direction of the new segment.
      final previousStep = steps.removeLast();
      steps.add(StationStep(
        name: previousStep.name,
        lineName: previousStep.lineName,
        lineColor: previousStep.lineColor,
        isTransfer: true,
        transferNotice: line.name == previousStep.lineName
            ? 'Change trains at ${current.station} for the branch'
            : 'Transfer to ${line.name} at ${current.station}',
        direction: _directionFor(ordered, i),
      ));
      continue;
    }
    steps.add(StationStep(
      name: current.station,
      lineName: line.name,
      lineColor: line.color,
      direction: i == 0 ? _directionFor(ordered, i) : null,
    ));
  }

  return MetroRoute(
    steps: steps,
    stops: steps.length - 1,
    transfers: transfers,
  );
}

/// "Line 1 towards New El-Marg" for the segment starting at [index].
String? _directionFor(List<_Node> path, int index) {
  if (index + 1 >= path.length) return null;
  final current = path[index];
  final next = path[index + 1];
  final line = metroLines[current.lineIndex];
  final currentIndex = line.stations.indexOf(current.station);
  final nextIndex = line.stations.indexOf(next.station);
  if (currentIndex == -1 || nextIndex == -1) return null;
  final terminus =
      nextIndex > currentIndex ? line.lastStation : line.firstStation;
  return '${line.name} towards $terminus';
}
