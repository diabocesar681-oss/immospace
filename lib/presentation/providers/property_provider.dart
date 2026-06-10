import 'package:flutter/material.dart';
import '../../domain/entities/property.dart';
import '../../data/repositories/mock_property_repository.dart';

class PropertyProvider extends ChangeNotifier {
  final MockPropertyRepository _repository = MockPropertyRepository();

  List<Property> _properties = [];
  Property? _selectedProperty;
  bool _isLoading = false;

  List<Property> get properties => _properties;
  Property? get selectedProperty => _selectedProperty;
  bool get isLoading => _isLoading;

  Future<void> fetchProperties() async {
    _isLoading = true;
    notifyListeners();
    _properties = await _repository.getProperties();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchPropertyDetail(String id) async {
    _isLoading = true;
    notifyListeners();
    _selectedProperty = await _repository.getPropertyById(id);
    _isLoading = false;
    notifyListeners();
  }
}