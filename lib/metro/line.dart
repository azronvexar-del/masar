import 'package:flutter/material.dart';

/// One physical line (or branch) of the Cairo Metro network.
///
/// The real network colours are: Line 1 blue, Line 2 red, Line 3 green.
class MetroLine {
  final String name;
  final String colorName;
  final Color color;
  final List<String> stations;

  const MetroLine({
    required this.name,
    required this.colorName,
    required this.color,
    required this.stations,
  });

  String get firstStation => stations.first;
  String get lastStation => stations.last;
}

List<String> line1 = [
  "Helwan",
  "Ain Helwan",
  "Helwan University",
  "Wadi Hof",
  "Hadayek Helwan",
  "El-Maasara",
  "Tora El-Asmant",
  "Kozzika",
  "Tora El-Balad",
  "Sakanat El-Maadi",
  "Maadi",
  "Hadayek El-Maadi",
  "Dar El-Salam",
  "El-Zahraa",
  "Mar Girgis",
  "El-Malek El-Saleh",
  "Al-Sayeda Zeinab",
  "Saad Zaghloul",
  "Sadat",
  "Nasser",
  "Orabi",
  "Al-Shohadaa",
  "Ghamra",
  "El-Demerdash",
  "Manshiet El-Sadr",
  "Kobri El-Qobba",
  "Hammamat El-Qobba",
  "Saray El-Qobba",
  "Hadayeq El-Zaitoun",
  "Helmeyet El-Zaitoun",
  "El-Matareyya",
  "Ain Shams",
  "Ezbet El-Nakhl",
  "El-Marg",
  "New El-Marg",
];

List<String> line2 = [
  "Shoubra El-Kheima",
  "Kolleyyet El-Zeraa",
  "Mezallat",
  "Khalafawy",
  "St. Teresa",
  "Rod El-Farag",
  "Masarra",
  "Al-Shohadaa",
  "Attaba",
  "Mohamed Naguib",
  "Sadat",
  "Opera",
  "Dokki",
  "Bohooth",
  "Cairo University",
  "Faisal",
  "Giza",
  "Omm El-Misryeen",
  "Sakiat Mekki",
  "El-Mounib",
];

List<String> line3 = [
  "Adly Mansour",
  "El-Haykstep",
  "Omar Ibn El-Khattab",
  "Qobaa",
  "Hesham Barakat",
  "El-Nozha",
  "El-Shams Club",
  "Alf Maskan",
  "Heliopolis",
  "Haroun",
  "Al-Ahram",
  "Koleyet El-Banat",
  "Stadium",
  "Fair Zone",
  "Abbassia",
  "Abdou Pasha",
  "El-Geish",
  "Bab El-Shaaria",
  "Attaba",
  "Nasser",
  "Maspero",
  "Safaa Hegazy",
  "Kit Kat",
  "Sudan",
  "Imbaba",
  "El-Bohy",
  "Al-Qawmia",
  "Ring Road",
  "Rod El-Farag",
];

List<String> line3CairoUniversityBranch = [
  "Kit Kat",
  "Al-Tawfikia",
  "Wadi El-Nile",
  "Gameat El-Dowal",
  "Bulak El-Dakrour",
  "Cairo University",
];

List<String> allStations =
    <String>{
      ...line1,
      ...line2,
      ...line3,
      ...line3CairoUniversityBranch,
    }.toList()..sort();

/// All lines including the Line 3 Cairo University branch, which is
/// treated as its own segment for routing (trains split at Kit Kat).
final List<MetroLine> metroLines = [
  MetroLine(
    name: 'Line 1',
    colorName: 'Blue',
    color: const Color(0xFF1565C0),
    stations: line1,
  ),
  MetroLine(
    name: 'Line 2',
    colorName: 'Red',
    color: const Color(0xFFE53935),
    stations: line2,
  ),
  MetroLine(
    name: 'Line 3',
    colorName: 'Green',
    color: const Color(0xFF43A047),
    stations: line3,
  ),
  MetroLine(
    name: 'Line 3',
    colorName: 'Green',
    color: const Color(0xFF43A047),
    stations: line3CairoUniversityBranch,
  ),
];

/// Stations where passengers can actually change lines.
///
/// Note: "Rod El-Farag" exists on both Line 2 and Line 3, but those are
/// two different stations and NOT an interchange, so it is excluded.
const Set<String> interchangeStations = {
  'Sadat',
  'Al-Shohadaa',
  'Nasser',
  'Attaba',
  'Cairo University',
  'Kit Kat',
};