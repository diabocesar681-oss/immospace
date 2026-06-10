import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ar_flutter_plugin/ar_flutter_plugin.dart';
import 'package:ar_flutter_plugin/datatypes/config_planedetection.dart';
import 'package:ar_flutter_plugin/managers/ar_session_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_object_manager.dart';
import 'package:ar_flutter_plugin/managers/ar_anchor_manager.dart';
import 'package:ar_flutter_plugin/models/ar_anchor.dart';
import 'package:ar_flutter_plugin/models/ar_node.dart';
import 'package:ar_flutter_plugin/datatypes/node_types.dart';
import 'package:vector_math/vector_math_64.dart' as vector;
import '../providers/ar_provider.dart';

class ARPlacementScreen extends StatefulWidget {
  const ARPlacementScreen({super.key});

  @override
  State<ARPlacementScreen> createState() => _ARPlacementScreenState();
}

class _ARPlacementScreenState extends State<ARPlacementScreen> {
  ARSessionManager? arSessionManager;
  ARObjectManager? arObjectManager;
  ARAnchorManager? arAnchorManager;

  @override
  void dispose() {
    arSessionManager?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Incrustation Réalité Augmentée'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<ARProvider>().clearScene();
              arAnchorManager?.removeAllAnchors();
            },
          )
        ],
      ),
      body: Consumer<ARProvider>(
        builder: (context, arProvider, child) {
          return Stack(
            children: [
              ARView(
                onARViewCreated: onARViewCreated,
                planeDetectionConfig: PlaneDetectionConfig.horizontal,
              ),
              if (!arProvider.isPlaneDetected)
                Positioned(
                  top: 20,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black80,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: const [
                        CircularProgressIndicator(strokeWidth: 2),
                        SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            'Analyse de l\'environnement : Balayez lentement le sol avec votre smartphone pour détecter une surface plane.',
                            style: TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              Positioned(
                bottom: 20,
                left: 16,
                right: 16,
                child: Card(
                  color: Colors.white.withOpacity(0.9),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Modèle sélectionné : ${arProvider.furnitureToPlace?.name ?? "Aucun"}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Touchez le sol détecté pour instancier à l\'échelle 1:1. Utilisez deux doigts pour la rotation.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          );
        },
      ),
    );
  }

  void onARViewCreated(
    ARSessionManager arSessionManager,
    ARObjectManager arObjectManager,
    ARAnchorManager arAnchorManager,
    ARLocationManager arLocationManager,
  ) {
    this.arSessionManager = arSessionManager;
    this.arObjectManager = arObjectManager;
    this.arAnchorManager = arAnchorManager;

    this.arSessionManager!.onInitialize(
          showFeaturePoints: false,
          showPlanes: true,
          showWorldOrigin: false,
          handlePans: true,
          handleRotation: true,
        );
    this.arObjectManager!.onInitialize();

    this.arSessionManager!.onPlaneOrPointTap = onPlaneTap;
    context.read<ARProvider>().updatePlaneDetection(true);
  }

  Future<void> onPlaneTap(List<ARHitTestResult> hitTestResults) async {
    final arProvider = context.read<ARProvider>();
    if (arProvider.furnitureToPlace == null) return;

    var singleHitTestResult = hitTestResults.firstWhere(
        (hitTestResult) => hitTestResult.type == ARHitTestResultType.plane);
    
    var newAnchor = ARPlaneAnchor(transformation: singleHitTestResult.worldTransform);
    bool? didAddAnchor = await arAnchorManager!.addAnchor(newAnchor);
    
    if (didAddAnchor != null && didAddAnchor) {
      var newNode = ARNode(
        type: NodeType.localGLTF2,
        uri: arProvider.furnitureToPlace!.modelPath,
        scale: vector.Vector3(1.0, 1.0, 1.0),
        position: vector.Vector3(0.0, 0.0, 0.0),
        rotation: vector.Vector4(1.0, 0.0, 0.0, 0.0),
      );
      
      bool? didAddNode = await arObjectManager!.addNode(newNode, planeAnchor: newAnchor);
      if (didAddNode != null && didAddNode) {
        arProvider.addPlacedNode(newNode, newAnchor);
      }
    }
  }
}