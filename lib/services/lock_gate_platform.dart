import 'dart:async';
import 'package:flutter/services.dart';

abstract class LockGatePlatform {
  Future<bool> requestPermissions();
  Future<void> setGuardedApps(List<String> platformIds);
  Future<void> liftForMinutes(String platformId, int minutes);
  Future<bool> isPlatformReady();
  Stream<String> get onGuardedAppTriggered;
  Future<int> getScreenTime(String platformId);
}

class MethodChannelLockGate implements LockGatePlatform {
  static const _channel = MethodChannel('com.discipline.os/lock');
  final _ctrl = StreamController<String>.broadcast();

  MethodChannelLockGate() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'trigger') {
        final app = call.arguments as String? ?? '';
        _ctrl.add(app);
      }
    });
  }

  @override
  Future<bool> requestPermissions() async {
    final res = await _channel.invokeMethod<bool>('requestPermissions');
    return res ?? true;
  }

  @override
  Future<void> setGuardedApps(List<String> platformIds) async {
    await _channel.invokeMethod('setGuardedApps', platformIds);
  }

  @override
  Future<void> liftForMinutes(String platformId, int minutes) async {
    await _channel
        .invokeMethod('liftForMinutes', {'id': platformId, 'minutes': minutes});
  }

  @override
  Future<bool> isPlatformReady() async {
    final res = await _channel.invokeMethod<bool>('isPlatformReady');
    return res ?? false;
  }

  @override
  Stream<String> get onGuardedAppTriggered => _ctrl.stream;

  @override
  Future<int> getScreenTime(String platformId) async {
    final res = await _channel.invokeMethod<int>('getScreenTime', platformId);
    return res ?? 0;
  }
}
