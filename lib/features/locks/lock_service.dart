import 'dart:async';
import '../../services/lock_gate_platform.dart';
import '../../data/repos/whitelist_repo.dart';
import '../../core/router.dart';

class LockService {
  final LockGatePlatform platform;
  final WhitelistRepo whitelist;
  late final StreamSubscription _sub;

  LockService({required this.platform, required this.whitelist}) {
    _sub = platform.onGuardedAppTriggered.listen(_onTriggered);
  }

  void _onTriggered(String platformId) async {
    final expiry = await whitelist.getExpiry(platformId);
    final now = DateTime.now().millisecondsSinceEpoch;
    if (expiry != null && expiry > now) {
      // still whitelisted
      return;
    }
    // Navigate to gate route in Flutter
    try {
      router.go('/gate?app=$platformId');
    } catch (_) {}
  }

  Future<void> dispose() async {
    await _sub.cancel();
  }
}
