# 4.2.0

## New Features

- Added `isLogcatDetected` on Android to detect logcat via multi-layer checks (ADB/USB & wireless debugging, installed logcat viewer apps, persistent `logcatd` service/properties, and running `logcat`/`logcatd` processes).

# 4.1.0

## Changes

- Added the `FlutterFramework` dependency to `Package.swift` (required by future Flutter versions).
- Raised minimum Flutter version to 3.41.0 and Dart SDK to 3.11.0.
- `isEmulator` now works on iOS: returns `true` when running in the iOS Simulator.
- Fixed: on iOS, calling an unsupported check (`isRooted`, `isDevelopmentModeEnable`, `isMockLocationEnabled`, `isOnExternalStorage`) never completed. It now throws `MissingPluginException`, like unsupported checks on Android.
- Fixed: iOS builds failed because `Package.swift` declared iOS 12 while the `FlutterFramework` dependency requires iOS 13. The minimum iOS version is now 13.0.
- Fixed: Android builds failed on AGP 9 with built-in Kotlin. The plugin now applies `kotlin-android` only when AGP's built-in Kotlin is off (AGP 8, or `android.builtInKotlin=false`).

# 4.0.0

## New Features

- Added support for iOS SPMs
- Upgrading to latest flutter and dart sdk
