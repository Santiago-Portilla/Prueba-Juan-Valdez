package com.example.app_products; 

import android.content.Context;
import android.os.BatteryManager;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;

public class BatteryLevelPlugin implements MethodChannel.MethodCallHandler {
  private final Context context;

  public BatteryLevelPlugin(Context context) { this.context = context; }

  public static void register(MethodChannel channel, Context context) {
    channel.setMethodCallHandler(new BatteryLevelPlugin(context));
  }

  @Override
  public void onMethodCall(MethodCall call, MethodChannel.Result result) {
    if ("getBatteryLevel".equals(call.method)) {
      BatteryManager bm = (BatteryManager) context.getSystemService(Context.BATTERY_SERVICE);
      int level = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY);
      result.success(level);
    } else {
      result.notImplemented();
    }
  }
}
