import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app_products/battery/battery_channel.dart';

void main() {
  const channel = MethodChannel('com.example.app/battery');

  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'getBatteryLevel') return 88;
        return null;
      });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(channel, null);
  });

  test('retorna nivel mockeado', () async {
    final level = await BatteryChannel.level();
    expect(level, 88);
  });
}
