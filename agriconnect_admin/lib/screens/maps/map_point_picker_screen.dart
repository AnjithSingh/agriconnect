import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPointPickerScreen extends StatefulWidget {
  const MapPointPickerScreen({super.key});

  @override
  State<MapPointPickerScreen> createState() => _MapPointPickerScreenState();
}

class _MapPointPickerScreenState extends State<MapPointPickerScreen> {
  LatLng? selected;
  final Set<Marker> markers = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Select Location")),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(17.3850, 78.4867),
          zoom: 12,
        ),
        markers: markers,
        onTap: (latLng) {
          setState(() {
            selected = latLng;
            markers.clear();
            markers.add(
              Marker(markerId: const MarkerId("m"), position: latLng),
            );
          });
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: selected == null
            ? null
            : () => Navigator.pop(context, selected),
        child: const Icon(Icons.check),
      ),
    );
  }
}
