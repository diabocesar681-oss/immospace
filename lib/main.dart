import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'presentation/providers/property_provider.dart';
import 'presentation/providers/vr_provider.dart';
import 'presentation/providers/furniture_provider.dart';
import 'presentation/providers/ar_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Verrouillage de la configuration en orientation portrait exclusive par défaut
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const ImmoSpaceApp());
}

class ImmoSpaceApp extends StatelessWidget {
  const ImmoSpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PropertyProvider()),
        ChangeNotifierProvider(create: (_) => VRProvider()),
        ChangeNotifierProvider(create: (_) => FurnitureProvider()),
        ChangeNotifierProvider(create: (_) => ARProvider()),
      ],
      child: MaterialApp.router(
        title: 'ImmoSpace',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: AppRoutes.router,
      ),
    );
  }
}