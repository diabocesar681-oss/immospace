import '../../domain/entities/property.dart';
import '../../domain/entities/room.dart';
import '../../domain/entities/hotspot.dart';

class PropertyModel extends Property {
  const PropertyModel({
    required super.id,
    required super.title,
    required super.address,
    required super.thumbnail,
    required super.rooms,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] as String,
      title: json['title'] as String,
      address: json['address'] as String,
      thumbnail: json['thumbnail'] as String,
      rooms: (json['rooms'] as List<dynamic>)
          .map((r) => RoomModel.fromJson(r as Map<String, dynamic>))
          .toList(),
    );
  }
}

class RoomModel extends Room {
  const RoomModel({
    required super.id,
    required super.name,
    required super.panoramaPath,
    required super.hotspots,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as String,
      name: json['name'] as String,
      panoramaPath: json['panoramaPath'] as String,
      hotspots: (json['hotspots'] as List<dynamic>)
          .map((h) => HotspotModel.fromJson(h as Map<String, dynamic>))
          .toList(),
    );
  }
}

class HotspotModel extends Hotspot {
  const HotspotModel({
    required super.targetRoomId,
    required super.yaw,
    required super.pitch,
  });

  factory HotspotModel.fromJson(Map<String, dynamic> json) {
    return HotspotModel(
      targetRoomId: json['targetRoomId'] as String,
      yaw: (json['yaw'] as num).toDouble(),
      pitch: (json['pitch'] as num).toDouble(),
    );
  }
}