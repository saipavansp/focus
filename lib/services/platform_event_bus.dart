import 'dart:async';

class PlatformEventBus {
  final _ctrl = StreamController<String>.broadcast();
  Stream<String> get onTrigger => _ctrl.stream;
  void emit(String platformId) => _ctrl.add(platformId);
}
