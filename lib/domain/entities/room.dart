import 'hotspot.dart';

class Room {
  final String id;
  final String name;
  final String panoramaPath;
  final List<Hotspot> hotspots;

  const Room({
    required this.id,
    required this.name,
    required this.panoramaPath,
    required this.hotspots,
  });
}