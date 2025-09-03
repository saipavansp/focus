import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/router.dart';
import 'core/theming.dart';
import 'features/locks/lock_service.dart';
import 'services/lock_gate_platform.dart';
import 'data/repos/whitelist_repo.dart';

class App extends ConsumerWidget {
  const App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Initialize lock service (simple singleton lifetime for demo)
    _lockService ??= LockService(
        platform: MethodChannelLockGate(), whitelist: WhitelistRepo());
    return MaterialApp.router(
      title: 'Discipline OS',
      theme: buildTheme(),
      routerConfig: router,
    );
  }
}

LockService? _lockService;
