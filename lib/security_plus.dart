import 'package:flutter/services.dart';

/// A Flutter plugin to check for security alerts
class SecurityPlus {
  static const MethodChannel _channel = MethodChannel('security_plus');

  /// Android Root check
  /// This gets the value from native channel to Flutter to know if the phone is rooted
  static Future<bool> get isRooted async {
    final bool isRooted = await _channel.invokeMethod('isRooted');
    return isRooted;
  }

  /// iOS JailBroken check
  /// This gets the value from native channel to Flutter to know if the phone is jailbroken
  static Future<bool> get isJailBroken async {
    final bool isJailBroken = await _channel.invokeMethod('isJailBroken');
    return isJailBroken;
  }

  /// Emulator / Simulator check (Android and iOS)
  /// Android: checks build properties for known emulator values.
  /// iOS: returns true when running in the iOS Simulator.
  static Future<bool> get isEmulator async {
    final bool isEmulator = await _channel.invokeMethod('isEmulator');
    return isEmulator;
  }

  /// Android External Storage check
  /// This gets the value from native channel to Flutter to know if the app is running on external storage
  static Future<bool> get isOnExternalStorage async {
    final bool isOnExternalStorage =
        await _channel.invokeMethod('isOnExternalStorage');
    return isOnExternalStorage;
  }

  /// Android Development Mode check
  /// This gets the value from native channel to Flutter to know if the app is running in development mode
  static Future<bool> get isDevelopmentModeEnable async {
    final bool isDevelopmentModeEnable =
        await _channel.invokeMethod('isDevelopmentModeEnable');
    return isDevelopmentModeEnable;
  }

  /// Android Mock Location check
  /// This gets the value from native channel to Flutter to know if the app is running in mock location mode
  static Future<bool> get isMockLocationEnabled async {
    final bool isMockLocationEnabled =
        await _channel.invokeMethod('isMockLocationEnabled');
    return isMockLocationEnabled;
  }

  /// Android Logcat detection check
  /// This gets the value from native channel to Flutter to know if logcat is detected on Android.
  /// Supported on Android only (throws [MissingPluginException] on iOS).
  static Future<bool> get isLogcatDetected async {
    final bool isLogcatDetected =
        await _channel.invokeMethod('isLogcatDetected');
    return isLogcatDetected;
  }
}
