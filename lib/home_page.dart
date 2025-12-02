import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'map_page.dart';
import 'osm_map_page.dart';
import 'event_list_page.dart'; // pastikan file ini ada!

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Position? _current;
  bool _tracking = false;
  Stream<Position>? _stream;

  // === BUTTON GET CURRENT ===
  Future<void> _getCurrent() async {
    LocationPermission perm = await Geolocator.requestPermission();
    if (perm == LocationPermission.denied ||
        perm == LocationPermission.deniedForever) {
      return;
    }

    final pos = await Geolocator.getCurrentPosition();
    setState(() => _current = pos);
  }

  // === BUTTON START / STOP TRACKING ===
  void _toggleTracking() {
    if (_tracking) {
      setState(() {
        _tracking = false;
        _stream = null;
      });
    } else {
      _stream = Geolocator.getPositionStream();
      _stream!.listen((pos) {
        setState(() => _current = pos);
      });
      setState(() => _tracking = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Event Kampus Locator")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              _current == null
                  ? "Belum ada data"
                  : "Lat: ${_current!.latitude}\nLng: ${_current!.longitude}",
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // =====================================================
            //                    BUTTON AREA
            // =====================================================
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [

                // === GET CURRENT ===
                ElevatedButton.icon(
                  onPressed: _getCurrent,
                  icon: const Icon(Icons.my_location),
                  label: const Text('Get Current'),
                ),

                // === START / STOP TRACKING ===
                FilledButton.icon(
                  onPressed: _toggleTracking,
                  icon: Icon(_tracking ? Icons.stop : Icons.play_arrow),
                  label: Text(_tracking ? 'Stop Tracking' : 'Start Tracking'),
                ),

                // === BUKA GOOGLE MAPS (PAKAI LAT LNG) ===
                ElevatedButton(
                  onPressed: _current == null
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => MapPage(
                                lat: _current!.latitude,
                                lng: _current!.longitude,
                              ),
                            ),
                          );
                        },
                  child: const Text("Buka Google Maps"),
                ),

                // === BUKA OPENSTREETMAP ===
                ElevatedButton(
                  onPressed: _current == null
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => OsmMapPage(
                                lat: _current!.latitude,
                                lng: _current!.longitude,
                              ),
                            ),
                          );
                        },
                  child: const Text("Buka OpenStreetMap"),
                ),

                // === LIST EVENT Kampus ===
                ElevatedButton(
                  onPressed: _current == null
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EventListPage(
                                userPosition: _current!,
                              ),
                            ),
                          );
                        },
                  child: const Text("Lihat Event Kampus"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
