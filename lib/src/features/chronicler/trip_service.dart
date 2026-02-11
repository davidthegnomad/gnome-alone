import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:gnome_alone/src/core/database_helper.dart';
import 'package:uuid/uuid.dart';

class TripService {
  static final TripService _instance = TripService._internal();
  factory TripService() => _instance;
  TripService._internal();

  final _db = DatabaseHelper();
  StreamSubscription<Position>? _positionSubscription;
  String? _activeTripId;

  String? get activeTripId => _activeTripId;

  Future<void> startTrip(String name) async {
    final tripId = const Uuid().v4();
    final db = await _db.database;
    await db.insert('trips', {
      'id': tripId,
      'name': name,
      'start_time': DateTime.now().toIso8601String(),
      'is_active': 1,
    });

    _activeTripId = tripId;
    _startTracking();
  }

  void _startTracking() {
    _positionSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Log point every 10 meters
      ),
    ).listen((Position position) {
      if (_activeTripId != null) {
        _db.insertPoint(_activeTripId!, position.latitude, position.longitude);
      }
    });
  }

  Future<void> stopTrip() async {
    if (_activeTripId == null) return;

    final db = await _db.database;
    await db.update(
      'trips',
      {
        'end_time': DateTime.now().toIso8601String(),
        'is_active': 0,
      },
      where: 'id = ?',
      whereArgs: [_activeTripId],
    );

    _activeTripId = null;
    await _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  Future<void> addJournalEntry({
    required String title,
    required String content,
    String? mediaPath,
    String? mediaType,
  }) async {
    if (_activeTripId == null) return;

    Position pos = await Geolocator.getCurrentPosition();
    final db = await _db.database;
    await db.insert('journal_entries', {
      'title': title,
      'content': content,
      'timestamp': DateTime.now().toIso8601String(),
      'lat': pos.latitude,
      'lng': pos.longitude,
      'media_path': mediaPath,
      'media_type': mediaType,
      'trip_id': _activeTripId,
    });
  }

  Future<List<Map<String, dynamic>>> getAllTrips() async {
    final db = await _db.database;
    return await db.query('trips', orderBy: 'start_time DESC');
  }

  Future<List<Map<String, dynamic>>> getJournalEntries(String tripId) async {
    final db = await _db.database;
    return await db.query('journal_entries', where: 'trip_id = ?', whereArgs: [tripId]);
  }

  Future<List<Map<String, dynamic>>> getPathPoints(String tripId) async {
    final db = await _db.database;
    return await db.query('path_points', where: 'trip_id = ?', whereArgs: [tripId]);
  }
}
