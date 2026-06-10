import 'package:flutter/material.dart';
import '../../domain/entities/room.dart';
import '../../domain/entities/property.dart';

class VRProvider extends ChangeNotifier {
  Room? _currentRoom;
  bool _isGyroscopeEnabled = true;

  Room? get currentRoom => _currentRoom;
  bool get isGyroscopeEnabled => _isGyroscopeEnabled;

  void initializeVR(Property property, String initialRoomId) {
    try {
      _currentRoom = property.rooms.firstWhere((r) => r.id == initialRoomId);
    } catch (_) {
      if (property.rooms.isNotEmpty) {
        _currentRoom = property.rooms.first;
      }
    }
    notifyListeners();
  }

  void navigateToRoom(Property property, String roomId) {
    _currentRoom = property.rooms.firstWhere((r) => r.id == roomId);
    notifyListeners();
  }

  void toggleGyroscope() {
    _isGyroscopeEnabled = !_isGyroscopeEnabled;
    notifyListeners();
  }
}