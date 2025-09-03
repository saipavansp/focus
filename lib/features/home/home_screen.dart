import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/repos/settings_repo.dart';
import '../../data/repos/rules_repo.dart';
import '../../services/lock_gate_platform.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  static Future<void> startAddChallengeFlow(BuildContext context) async {
    // Simplified: pick from saved or demo apps
    final apps = await SettingsRepo().loadGuardedApps();
    final list = apps.isNotEmpty ? apps : ['com.instagram.android', 'com.facebook.katana'];
    final selected = await showModalBottomSheet<String>(
        context: context,
        builder: (c) => ListView(
              children: list
                  .map((p) => ListTile(
                        title: Text(p),
                        onTap: () => Navigator.of(c).pop(p),
                      ))
                  .toList(),
            ));
    if (selected == null) return;
    // Ask for pushup reps
    final controller = TextEditingController(text: '10');
    final reps = await showDialog<int?>(
        context: context,
        builder: (c) => AlertDialog(
              title: const Text('Pushups Challenge'),
              content: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Target reps'),
              ),
              actions: [
                TextButton(onPressed: () => Navigator.of(c).pop(), child: const Text('Cancel')),
                TextButton(
                    onPressed: () => Navigator.of(c).pop(int.tryParse(controller.text)),
                    child: const Text('Start'))
              ],
            ));
    if (reps == null || reps <= 0) return;
    // Persist rule and sync guarded apps
    await RulesRepo().setPushupsRule(selected, reps);
    final current = await SettingsRepo().loadGuardedApps();
    final updated = {...current, selected}.toList();
    await SettingsRepo().saveGuardedApps(updated);
    await MethodChannelLockGate().setGuardedApps(updated);
    // Go to gate with reps param and app id
    GoRouter.of(context).go('/gate?app=$selected&reps=$reps');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
          future: RulesRepo().listRules(),
          builder: (context, snap) {
            final rules = snap.data ?? [];
            if (rules.isEmpty) {
              return const Center(child: Text('Tap + to add a challenge'));
            }
            return ListView(
              children: rules
                  .map((r) => ListTile(
                        title: Text(r['platformId'] as String),
                        subtitle: Text('Pushups: ${r['reps']} reps'),
                        trailing: ElevatedButton(
                          child: const Text('Start'),
                          onPressed: () {
                            final app = r['platformId'] as String;
                            final reps = r['reps'] as int;
                            GoRouter.of(context).go('/gate?app=$app&reps=$reps');
                          },
                        ),
                      ))
                  .toList(),
            );
          }),
    );
  }
}


