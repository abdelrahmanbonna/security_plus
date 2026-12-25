# Security Policy

## Security Features and Updates

### Version 4.2.0 (Latest)

- New Features
  - Added Android logcat detection (`isLogcatDetected`) combining ADB/USB & wireless debugging, installed logcat viewer apps, persistent `logcatd` service/properties, and running `logcat`/`logcatd` processes

### Version 4.1.0

- New Features & Fixes
  - Added `FlutterFramework` SPM dependency and raised minimum iOS version to 13.0
  - Added iOS Simulator detection to `isEmulator` and fixed unsupported iOS method channel calls
  - Added Android Gradle Plugin 9 built-in Kotlin compatibility
  - Raised minimum Flutter (3.41.0) and Dart SDK (3.11.0) constraints
