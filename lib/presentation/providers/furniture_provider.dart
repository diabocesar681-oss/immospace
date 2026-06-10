import 'package:flutter/material.dart';
import '../../domain/entities/furniture.dart';
import '../../data/repositories/mock_property_repository.dart';

class FurnitureProvider extends ChangeNotifier {
  final MockPropertyRepository _repository = MockPropertyRepository();

  List<Furniture> _catalog = [];
  Furniture? _selectedFurniture;
  String _currentCategory = 'Fauteuils';
  bool _isLoading = false;

  List<Furniture> get catalog => _catalog.where((f) => f.category == _currentCategory).toList();
  List<String> get categories => ['Fauteuils', 'Tables', 'Luminaires'];
  Furniture? get selectedFurniture => _selectedFurniture;
  String get currentCategory => _currentCategory;
  bool get isLoading => _isLoading;

  Future<void> loadCatalog() async {
    _isLoading = true;
    notifyListeners();
    _catalog = await _repository.getFurnitureCatalog();
    _isLoading = false;
    notifyListeners();
  }

  void changeCategory(String category) {
    _currentCategory = category;
    notifyListeners();
  }

  void selectFurniture(Furniture furniture) {
    _selectedFurniture = furniture;
    notifyListeners();
  }
}