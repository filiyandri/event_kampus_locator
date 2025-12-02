import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:math';

class EventListPage extends StatelessWidget {
  final Position userPosition;

  EventListPage({required this.userPosition});

  final List<Map<String, dynamic>> events = [
    {
      "name": "Seminar Teknologi AI",
      "lat": -7.4246,
      "lng": 109.2417,
    },
    {
      "name": "Workshop Flutter",
      "lat": -7.4251,
      "lng": 109.2420,
    },
    {
      "name": "Lomba Startup Digital",
      "lat": -7.4238,
      "lng": 109.2405,
    },
  ];

  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371; // radius Bumi (km)
    double dLat = _deg2rad(lat2 - lat1);
    double dLon = _deg2rad(lon2 - lon1);

    double a = sin(dLat/2) * sin(dLat/2) +
        cos(_deg2rad(lat1)) * cos(_deg2rad(lat2)) *
        sin(dLon/2) * sin(dLon/2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _deg2rad(double deg) => deg * (pi / 180);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Event Kampus")),
      body: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) {
          var event = events[index];

          double distance = calculateDistance(
            userPosition.latitude,
            userPosition.longitude,
            event["lat"],
            event["lng"],
          );

          return ListTile(
            title: Text(event["name"]),
            subtitle: Text("Jarak: ${distance.toStringAsFixed(2)} km"),
            trailing: const Icon(Icons.arrow_forward_ios),
          );
        },
      ),
    );
  }
}
