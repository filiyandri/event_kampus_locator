import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

// MODEL EVENT
class CampusEvent {
  final String name;
  final String description;
  final double latitude;
  final double longitude;

  CampusEvent({
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
  });
}

// LIST EVENT
final events = <CampusEvent>[
  CampusEvent(
    name: "Seminar AI",
    description: "Aula Gedung A – Pukul 09:00",
    latitude: -7.4245,
    longitude: 109.2397,
  ),
  CampusEvent(
    name: "Job Fair Kampus",
    description: "Lapangan Utama – Pukul 08:00",
    latitude: -7.4251,
    longitude: 109.2402,
  ),
  CampusEvent(
    name: "Expo UKM",
    description: "GOR Kampus – Pukul 10:00",
    latitude: -7.4260,
    longitude: 109.2389,
  ),
];

// PAGE EVENT
class EventListPage extends StatefulWidget {
  final Position userPosition;

  const EventListPage({super.key, required this.userPosition});

  @override
  State<EventListPage> createState() => _EventListPageState();
}

class _EventListPageState extends State<EventListPage> {
  double calculateDistance(lat, lng) {
    return Geolocator.distanceBetween(
      widget.userPosition.latitude,
      widget.userPosition.longitude,
      lat,
      lng,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Event Kampus")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final e = events[index];
          final distMeters = calculateDistance(e.latitude, e.longitude);
          final distKm = distMeters / 1000;

          return Card(
            child: ListTile(
              title: Text(e.name),
              subtitle: Text("${e.description}\nJarak: ${distKm.toStringAsFixed(2)} km"),
            ),
          );
        },
      ),
    );
  }
}
