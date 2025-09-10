import 'package:flutter/services.dart';

class BatteryChannel {
  static const _ch = MethodChannel('com.example.app/battery');

  static Future<int> level() async {
    final v = await _ch.invokeMethod<int>('getBatteryLevel');
    return v ?? -1;
  }
}
