import 'room.dart';

class Property {
  final String id;
  final String title;
  final String address;
  final String thumbnail;
  final List<Room> rooms;

  const Property({
    required this.id,
    required this.title,
    required this.address,
    required this.thumbnail,
    required this.rooms,
  });
}