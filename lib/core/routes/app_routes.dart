import 'package:go_router/go_router.dart';
import '../../presentation/screens/splash_screen.dart';
import '../../presentation/screens/home_screen.dart';
import '../../presentation/screens/property_detail_screen.dart';
import '../../presentation/screens/vr_viewer_screen.dart';
import '../../presentation/screens/furniture_catalog_screen.dart';
import '../../presentation/screens/ar_placement_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String home = '/home';
  static const String propertyDetail = '/property';
  static const String vrViewer = '/vr';
  static const String catalog = '/catalog';
  static const String arPlacement = '/ar';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: propertyDetail,
        builder: (context, state) {
          final propertyId = state.extra as String;
          return PropertyDetailScreen(propertyId: propertyId);
        },
      ),
      GoRoute(
        path: vrViewer,
        builder: (context, state) {
          final extraData = state.extra as Map<String, dynamic>;
          return VRViewerScreen(
            propertyId: extraData['propertyId'] as String,
            initialRoomId: extraData['roomId'] as String,
          );
        },
      ),
      GoRoute(
        path: catalog,
        builder: (context, state) => const FurnitureCatalogScreen(),
      ),
      GoRoute(
        path: arPlacement,
        builder: (context, state) => const ARPlacementScreen(),
      ),
    ],
  );
}