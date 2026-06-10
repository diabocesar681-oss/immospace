import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:panorama/panorama.dart';
import '../providers/property_provider.dart';
import '../providers/vr_provider.dart';

class VRViewerScreen extends StatefulWidget {
  final String propertyId;
  final String initialRoomId;

  const VRViewerScreen({
    super.key,
    required this.propertyId,
    required this.initialRoomId,
  });

  @override
  State<VRViewerScreen> createState() => _VRViewerScreenState();
}

class _VRViewerScreenState extends State<VRViewerScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final property = context.read<PropertyProvider>().selectedProperty;
      if (property != null) {
        context.read<VRProvider>().initializeVR(property, widget.initialRoomId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final property = context.read<PropertyProvider>().selectedProperty;

    return Scaffold(
      body: Consumer<VRProvider>(
        builder: (context, vrProvider, child) {
          final room = vrProvider.currentRoom;

          if (room == null || property == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return Stack(
            children: [
              Positioned.fill(
                child: Panorama(
                  animSpeed: 0.0,
                  sensorControl: vrProvider.isGyroscopeEnabled 
                      ? SensorControl.Gyroscope 
                      : SensorControl.None,
                  child: Image.asset(room.panoramaPath),
                  hotspots: room.hotspots.map((hotspot) {
                    return Hotspot(
                      latitude: hotspot.pitch,
                      longitude: hotspot.yaw,
                      width: 60.0,
                      height: 60.0,
                      widget: Tooltip(
                        message: 'Aller vers une autre pièce',
                        child: InkWell(
                          onTap: () {
                            vrProvider.navigateToRoom(property, hotspot.targetRoomId);
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white70,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_circle_up_rounded,
                              size: 50,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Positioned(
                top: 40,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black64,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    room.name,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Positioned(
                bottom: 30,
                right: 16,
                child: FloatingActionButton(
                  backgroundColor: vrProvider.isGyroscopeEnabled ? Colors.green : Colors.blueGrey,
                  onPressed: () {
                    vrProvider.toggleGyroscope();
                  },
                  child: Icon(
                    vrProvider.isGyroscopeEnabled ? Icons.screen_rotation : Icons.screen_lock_rotation,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}