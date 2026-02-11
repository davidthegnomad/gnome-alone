import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'gnome_alone.db');
    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        CREATE TABLE vault_items(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          subtitle TEXT,
          file_path TEXT,
          file_type TEXT,
          icon_data INTEGER,
          added_on TEXT
        )
      ''');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    // Journal Entries (Chronicler)
    await db.execute('''
      CREATE TABLE journal_entries(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        content TEXT,
        timestamp TEXT,
        lat REAL,
        lng REAL,
        media_path TEXT,
        media_type TEXT,
        trip_id TEXT
      )
    ''');

    // Trips (Chronicler)
    await db.execute('''
      CREATE TABLE trips(
        id TEXT PRIMARY KEY,
        name TEXT,
        start_time TEXT,
        end_time TEXT,
        is_active INTEGER DEFAULT 1
      )
    ''');

    // GPX Points (Chronicler)
    await db.execute('''
      CREATE TABLE path_points(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        trip_id TEXT,
        lat REAL,
        lng REAL,
        timestamp TEXT,
        FOREIGN KEY (trip_id) REFERENCES trips (id)
      )
    ''');
    
    // Vault Items (Vault)
    await db.execute('''
      CREATE TABLE vault_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        subtitle TEXT,
        file_path TEXT,
        file_type TEXT,
        icon_data INTEGER,
        added_on TEXT
      )
    ''');
  }

  // Helper methods for insertion
  Future<void> insertPoint(String tripId, double lat, double lng) async {
    final db = await database;
    await db.insert('path_points', {
      'trip_id': tripId,
      'lat': lat,
      'lng': lng,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }
}
