// On-device scenarios for security_plus. Run on an Android emulator and an iOS Simulator:
//   flutter test integration_test -d <device>
// Expected values assume a stock (not rooted / not jailbroken) emulator or simulator
// with developer options and mock location off.
import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:security_plus/security_plus.dart';

const _timeout = Duration(seconds: 3);

/// Every check, by method name.
final Map<String, Future<bool> Function()> _checks = {
  'isRooted': () => SecurityPlus.isRooted,
  'isJailBroken': () => SecurityPlus.isJailBroken,
  'isEmulator': () => SecurityPlus.isEmulator,
  'isDevelopmentModeEnable': () => SecurityPlus.isDevelopmentModeEnable,
  'isMockLocationEnabled': () => SecurityPlus.isMockLocationEnabled,
  'isOnExternalStorage': () => SecurityPlus.isOnExternalStorage,
};

/// Checks each platform supports. Anything else must throw MissingPluginException.
const _android = {
  'isRooted',
  'isEmulator',
  'isDevelopmentModeEnable',
  'isMockLocationEnabled',
  'isOnExternalStorage',
};
const _ios = {'isJailBroken', 'isEmulator'};

Set<String> get _supported => Platform.isAndroid ? _android : _ios;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('S1 emulator detection', () {
    testWidgets('isEmulator is true on an emulator / Simulator', (_) async {
      expect(await SecurityPlus.isEmulator.timeout(_timeout), isTrue);
    });
  });

  group('S2-S6 supported checks return the clean-device value', () {
    for (final name in _checks.keys) {
      testWidgets(name, (_) async {
        if (!_supported.contains(name)) {
          markTestSkipped('$name is not supported on ${Platform.operatingSystem}');
          return;
        }
        if (name == 'isEmulator') return; // covered by S1
        expect(await _checks[name]!().timeout(_timeout), isFalse,
            reason: '$name should be false on a stock emulator/simulator');
      });
    }
  });

  group('S7 unsupported checks fail fast with MissingPluginException', () {
    for (final name in _checks.keys) {
      testWidgets(name, (_) async {
        if (_supported.contains(name)) {
          markTestSkipped('$name is supported on ${Platform.operatingSystem}');
          return;
        }
        await expectLater(
          _checks[name]!().timeout(_timeout),
          throwsA(isA<MissingPluginException>()),
        );
      });
    }
  });

  group('S8 no check hangs', () {
    testWidgets('all 6 checks settle within 3 s each', (_) async {
      final hung = <String>[];
      for (final e in _checks.entries) {
        try {
          await e.value().timeout(_timeout);
        } on TimeoutException {
          hung.add(e.key);
        } on MissingPluginException {
          // fine: settled
        }
      }
      expect(hung, isEmpty, reason: 'these never completed: $hung');
    });
  });

  group('S9 concurrent and repeated calls', () {
    testWidgets('5 rounds of all checks in parallel give stable results',
        (_) async {
      Future<Map<String, Object>> round() async {
        final entries = await Future.wait(_checks.entries.map((e) async {
          try {
            return MapEntry<String, Object>(
                e.key, await e.value().timeout(_timeout));
          } on MissingPluginException {
            return MapEntry<String, Object>(e.key, 'unsupported');
          }
        }));
        return Map.fromEntries(entries);
      }

      final first = await round();
      for (var i = 0; i < 4; i++) {
        expect(await round(), first);
      }
    });
  });
}
