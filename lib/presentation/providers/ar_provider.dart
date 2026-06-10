import 'package:flutter/material.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:ar_flutter_plugin/models/ar_anchor.dart';
import '../../domain/entities/furniture.dart';

class ARProvider extends ChangeNotifier {
  Furniture? _furnitureToPlace;
  final List<ARNode> _placedNodes = [];
  final List<ARAnchor> _placedAnchors = [];
  bool _isPlaneDetected = false;

  Furniture? get furnitureToPlace => _furnitureToPlace;
  List<ARNode> get placedNodes => _placedNodes;
  bool get isPlaneDetected => _isPlaneDetected;

  void setFurnitureToPlace(Furniture? furniture) {
    _furnitureToPlace = furniture;
    notifyListeners();
  }

  void updatePlaneDetection(bool detected) {
    _isPlaneDetected = detected;
    notifyListeners();
  }

  void addPlacedNode(ARNode node, ARAnchor anchor) {
    _placedNodes.add(node);
    _placedAnchors.add(anchor);
    notifyListeners();
  }

  void clearScene() {
    _placedNodes.clear();
    _placedAnchors.clear();
    notifyListeners();
  }
}