      mockResponses['isRooted'] = false;
      mockResponses['isEmulator'] = true;
      mockResponses['isMockLocationEnabled'] = false;

      expect(await SecurityPlus.isRooted, false);
      expect(await SecurityPlus.isEmulator, true);
      expect(await SecurityPlus.isMockLocationEnabled, false);
    });

    test('isFridaBusyBox should return false for secure device', () async {
      mockResponses['isFridaBusyBox'] = false;
      expect(await SecurityPlus.isFridaBusyBox, false);
    });

    test('isFridaBusyBox should return true for device with Frida/BusyBox', () async {
      mockResponses['isFridaBusyBox'] = true;
      expect(await SecurityPlus.isFridaBusyBox, true);
    });

    test('isFridaBusyBox should handle exceptions', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
        if (methodCall.method == 'isFridaBusyBox') {
          throw PlatformException(code: 'ERROR', message: 'Test error');
        }
        return false;
      });

      expect(() => SecurityPlus.isFridaBusyBox, throwsA(isA<PlatformException>()));
    });
  });

  group('Frida/BusyBox Detection Tests', () {
    test('isFridaBusyBox should return false for secure device', () async {
      mockResponses['isFridaBusyBox'] = false;
      expect(await SecurityPlus.isFridaBusyBox, false);
    });

    test('isFridaBusyBox should return true for device with Frida/BusyBox', () async {
      mockResponses['isFridaBusyBox'] = true;
      expect(await SecurityPlus.isFridaBusyBox, true);
    });

    test('isFridaBusyBox should handle exceptions', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
        if (methodCall.method == 'isFridaBusyBox') {
          throw PlatformException(code: 'ERROR', message: 'Test error');
        }
        return false;
      });

      expect(() => SecurityPlus.isFridaBusyBox, throwsA(isA<PlatformException>()));
    });
  });
}