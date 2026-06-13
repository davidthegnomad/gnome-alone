# Project SOP — gnome-alone

> Flutter mobile app — the ultimate offline outdoor companion with GPS, compass, and local storage.
> **Self-Evolving**: Agents update this file when processes change. See Self-Evolution Protocol.

---

## Environment Setup

```bash
# Navigate to project
cd 05_apps_and_extensions/in-development/gnome-alone

# Install Flutter dependencies
flutter pub get

# Verify Flutter environment
flutter doctor

# Required: Flutter SDK >= 3.0.0, < 4.0.0
```

## Development

```bash
# Run on connected device or emulator
flutter run

# Run on specific platform
flutter run -d chrome    # Web
flutter run -d android   # Android emulator
flutter run -d ios       # iOS simulator
```

### Key Directories
| Directory | Purpose |
|-----------|---------|
| `lib/` | Dart source code |
| `assets/images/` | Image assets |
| `assets/fonts/` | Custom fonts |
| `test/` | Flutter widget/unit tests |

### Key Dependencies
- **Framework**: Flutter SDK >= 3.0.0
- **Location**: geolocator, flutter_compass
- **Storage**: sqflite (SQLite), shared_preferences, path_provider
- **UI**: Google Fonts, flutter_animate, cupertino_icons
- **Utilities**: sensors_plus, uuid, file_picker

### Code Conventions
- Dart with Flutter lints (flutter_lints v3)
- Material Design
- Offline-first architecture (local SQLite database)

## Testing

```bash
# Run all tests
flutter test

# Run analyzer
flutter analyze
```

### Pre-Commit Checklist
- [ ] No analyzer warnings (`flutter analyze`)
- [ ] All tests pass (`flutter test`)
- [ ] Build succeeds (`flutter build apk`)
- [ ] SESSION_STATE.md is updated

## Deployment

```bash
# Build Android APK
flutter build apk

# Build Android App Bundle
flutter build appbundle

# Build iOS
flutter build ios
```

### Deployment Targets
| Environment | Platform | Branch/Trigger |
|-------------|----------|----------------|
| Android | Google Play Store | Manual build |
| iOS | Apple App Store | Manual build |

### Post-Deploy Checklist
- [ ] Verify app installs and runs
- [ ] Test GPS/compass on real device
- [ ] Test offline data persistence
- [ ] Update SESSION_STATE.md

## Troubleshooting

### Common Issues
| Issue | Fix |
|-------|-----|
| Geolocator permission denied | Check AndroidManifest.xml and Info.plist for location permissions |
| SQLite database error | Verify sqflite migration paths, check path_provider setup |
| Compass not working | Ensure device has magnetometer, check flutter_compass permissions |
| Asset not found | Ensure asset is listed in `flutter.assets` section of pubspec.yaml |

### Emergency Procedures
- **Rollback**: Upload previous build to app stores
- **Logs**: `flutter logs`, device console
- **Escalation**: Report to `02_ai_engineering/gnomad-swarm-core/`

---

*This SOP is a living document. Update it whenever processes change.*
