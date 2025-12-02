import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatelessWidget {
  final double lat;
  final double lng;

  const MapPage({super.key, required this.lat, required this.lng});

  @override
  Widget build(BuildContext context) {
    final pos = LatLng(lat, lng);

    return Scaffold(
      appBar: AppBar(title: const Text("Google Maps")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: pos, zoom: 17),
        markers: {
          Marker(
            markerId: const MarkerId("user"),
            position: pos,
            infoWindow: const InfoWindow(title: "Lokasi Anda"),
          ),
        },
        myLocationEnabled: true,
        zoomControlsEnabled: false,
      ),
    );
  }
}
