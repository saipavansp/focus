import 'package:flutter/material.dart';
import '../../services/lock_gate_platform.dart';
import 'package:go_router/go_router.dart';
import '../../data/repos/settings_repo.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Permissions')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final ok = await MethodChannelLockGate().requestPermissions();
            if (ok) {
              await SettingsRepo().setOnboardingCompleted(true);
              if (context.mounted) {
                GoRouter.of(context).go('/home');
              }
            }
          },
          child: const Text('Grant Permissions'),
        ),
      ),
    );
  }
}


