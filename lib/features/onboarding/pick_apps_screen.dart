import 'package:flutter/material.dart';
import '../../data/repos/settings_repo.dart';
import '../../services/lock_gate_platform.dart';

class PickAppsScreen extends StatefulWidget {
  const PickAppsScreen({Key? key}) : super(key: key);

  @override
  State<PickAppsScreen> createState() => _PickAppsScreenState();
}

class _PickAppsScreenState extends State<PickAppsScreen> {
  final _candidates = const ['com.instagram.android', 'com.facebook.katana', 'com.netflix.mediaclient'];
  final Set<String> _selected = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pick Apps to Guard')),
      body: ListView(
        children: _candidates
            .map((id) => CheckboxListTile(
                  title: Text(id),
                  value: _selected.contains(id),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        _selected.add(id);
                      } else {
                        _selected.remove(id);
                      }
                    });
                  },
                ))
            .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await SettingsRepo().saveGuardedApps(_selected.toList());
          // sync guarded list to native layer
          await MethodChannelLockGate().setGuardedApps(_selected.toList());
          Navigator.of(context).maybePop(true);
        },
        label: const Text('Save'),
        icon: const Icon(Icons.check),
      ),
    );
  }
}


