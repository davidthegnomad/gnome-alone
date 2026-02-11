import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:gnome_alone/src/core/theme/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WayfinderScreen extends StatefulWidget {
  const WayfinderScreen({super.key});

  @override
  State<WayfinderScreen> createState() => _WayfinderScreenState();
}

class _WayfinderScreenState extends State<WayfinderScreen> {
  Position? _currentPosition;
  double? _heading;
  Position? _savedLocation;
  double? _distanceToTarget;

  @override
  void initState() {
    super.initState();
    _initSensors();
    _loadSavedLocation();
  }

  void _initSensors() async {
    // Setup Location
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    Geolocator.getPositionStream().listen((Position position) {
      if (mounted) {
        setState(() {
          _currentPosition = position;
          _updateDistance();
        });
      }
    });

    // Setup Compass
    FlutterCompass.events?.listen((CompassEvent event) {
      if (mounted) {
        setState(() {
          _heading = event.heading;
        });
      }
    });
  }

  Future<void> _loadSavedLocation() async {
    final prefs = await SharedPreferences.getInstance();
    final lat = prefs.getDouble('saved_lat');
    final lng = prefs.getDouble('saved_lng');
    if (lat != null && lng != null) {
      setState(() {
        _savedLocation = Position(
          latitude: lat,
          longitude: lng,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0,
          headingAccuracy: 0,
        );
      });
    }
  }

  void _saveCurrentLocation() async {
    if (_currentPosition == null) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('saved_lat', _currentPosition!.latitude);
    await prefs.setDouble('saved_lng', _currentPosition!.longitude);
    setState(() {
      _savedLocation = _currentPosition;
      _updateDistance();
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Wayfinder: "Home" spot marked!')),
      );
    }
  }

  void _updateDistance() {
    if (_currentPosition != null && _savedLocation != null) {
      _distanceToTarget = Geolocator.distanceBetween(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        _savedLocation!.latitude,
        _savedLocation!.longitude,
      );
    }
  }

  double _calculateRotation() {
    if (_currentPosition == null || _savedLocation == null || _heading == null) {
      return 0.0;
    }

    double bearing = Geolocator.bearingBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      _savedLocation!.latitude,
      _savedLocation!.longitude,
    );

    // Rotation = (Bearing - Heading) converted to radians
    return (bearing - _heading!) * (math.pi / 180);
  }

  @override
  Widget build(BuildContext context) {
    final rotation = _calculateRotation();
    final isSpotSaved = _savedLocation != null;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'WAYFINDER',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 40),
          Stack(
            alignment: Alignment.center,
            children: [
              // Rotating Gnome
              Transform.rotate(
                angle: rotation,
                child: ColorFiltered(
                  colorFilter: isSpotSaved
                      ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                      : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
                  child: Image.asset(
                    'assets/images/gnome_top_down.png',
                    width: 250,
                    height: 250,
                  ),
                ),
              ),
              if (!isSpotSaved)
                Container(
                  padding: const EdgeInsets.all(8),
                  color: Colors.black54,
                  child: const Text('Where is Home?'),
                ),
            ],
          ),
          const SizedBox(height: 40),
          if (isSpotSaved && _distanceToTarget != null)
            Text(
              '${(_distanceToTarget! / 1000).toStringAsFixed(2)} km to Home',
              style: const TextStyle(fontSize: 18, color: ForestTheme.lightSylvan),
            ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: _saveCurrentLocation,
            icon: const Icon(Icons.location_on),
            label: Text(isSpotSaved ? 'Update Home Spot' : 'Mark My Spot'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}
