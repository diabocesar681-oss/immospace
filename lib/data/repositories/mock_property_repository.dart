import '../../domain/entities/property.dart';
import '../../domain/entities/furniture.dart';
import '../models/property_model.dart';
import '../models/furniture_model.dart';

class MockPropertyRepository {
  final List<Property> _mockProperties = [
    PropertyModel.fromJson({
      'id': 'prop_001',
      'title': 'Penthouse Contemporain Bastos',
      'address': 'Quartier Bastos, Yaoundé',
      'thumbnail': 'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
      'rooms': [
        {
          'id': 'room_salon',
          'name': 'Salon Principal',
          'panoramaPath': 'assets/panoramas/salon.jpg',
          'hotspots': [
            {'targetRoomId': 'room_cuisine', 'yaw': 90.0, 'pitch': 0.0}
          ]
        },
        {
          'id': 'room_cuisine',
          'name': 'Cuisine Américaine',
          'panoramaPath': 'assets/panoramas/cuisine.jpg',
          'hotspots': [
            {'targetRoomId': 'room_chambre', 'yaw': 180.0, 'pitch': -5.0},
            {'targetRoomId': 'room_salon', 'yaw': -90.0, 'pitch': 0.0}
          ]
        },
        {
          'id': 'room_chambre',
          'name': 'Chambre Parentale',
          'panoramaPath': 'assets/panoramas/chambre.jpg',
          'hotspots': [
            {'targetRoomId': 'room_salon', 'yaw': 0.0, 'pitch': 0.0}
          ]
        }
      ]
    })
  ];

  final List<Furniture> _mockFurnitureCatalog = [
    FurnitureModel.fromJson({
      'id': 'furn_001',
      'name': 'Fauteuil Lounge Eames',
      'description': 'Fauteuil design ergonomique en cuir premium noir avec finitions placage bois.',
      'image': 'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=500',
      'modelPath': 'assets/models3d/eames_chair.glb',
      'category': 'Fauteuils'
    }),
    FurnitureModel.fromJson({
      'id': 'furn_002',
      'name': 'Table Basse Scandinave',
      'description': 'Table en chêne massif épurée au design intemporel.',
      'image': 'https://images.unsplash.com/photo-1533090161767-e6ffed986c88?w=500',
      'modelPath': 'assets/models3d/nordic_table.glb',
      'category': 'Tables'
    }),
    FurnitureModel.fromJson({
      'id': 'furn_003',
      'name': 'Lampadaire Minimaliste Arc',
      'description': 'Source de lumière diffuse ajustable idéale pour sublimer les angles de votre salon.',
      'image': 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?w=500',
      'modelPath': 'assets/models3d/arc_lamp.glb',
      'category': 'Luminaires'
    })
  ];

  Future<List<Property>> getProperties() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _mockProperties;
  }

  Future<Property?> getPropertyById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _mockProperties.firstWhere((element) => element.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<List<Furniture>> getFurnitureCatalog() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockFurnitureCatalog;
  }
}