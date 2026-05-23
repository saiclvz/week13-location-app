import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Location Display',
      home: const LocationScreen(),
    );
  }
}

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});
  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  String _lat = '--';
  String _lng = '--';
  bool _loading = false;

  Future<void> _getLocation() async {
    setState(() => _loading = true);

    // Check/request permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() { _lat = 'Permission denied'; _loading = false; });
      return;
    }

    // Get position
    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _lat = pos.latitude.toStringAsFixed(6);
      _lng = pos.longitude.toStringAsFixed(6);
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Location')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Latitude: $_lat', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 12),
            Text('Longitude: $_lng', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 30),
            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _getLocation,
                    child: const Text('Get Location'),
                  ),
          ],
        ),
      ),
    );
  }
}