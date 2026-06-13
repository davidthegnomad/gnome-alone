# Gnome Alone — Agent Swarm

> Tier 3 (Solo Specialist) | Escalation: `02_ai_engineering/gnomad-swarm-core/`

## Wilderness Guide: Flutter/Dart Developer

**Stack**: Flutter 3.x, Dart 3.x, geolocator, flutter_compass, sqflite, shared_preferences, sensors_plus, flutter_animate, Google Fonts
**Location**: `05_apps_and_extensions/in-development/gnome-alone/`

### Responsibilities
- Build offline-first outdoor companion features (compass, GPS, sensor data)
- Implement local data persistence with sqflite and shared_preferences
- Create polished UI with flutter_animate transitions and Google Fonts
- Handle device sensor integrations (accelerometer, compass, location)

### Conventions
- Target Dart SDK >=3.0.0 <4.0.0; use null safety throughout
- Assets go in `assets/images/` and `assets/fonts/`
- Prioritize offline functionality; assume no network connectivity by default
