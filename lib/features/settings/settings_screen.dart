import 'package:flutter/material.dart';
import '../../data/repos/settings_repo.dart';
import '../../features/gate/tasks/task_types.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: FutureBuilder(
          future: SettingsRepo().load(),
          builder: (context, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final s = snap.data!;
            final controller = TextEditingController(text: s.defaultUnlockMinutes.toString());
            TaskType selected = taskTypeFromString(s.defaultTask);
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Default Task'),
                  const SizedBox(height: 8),
                  DropdownButton<TaskType>(
                    value: selected,
                    items: const [
                      DropdownMenuItem(value: TaskType.mathQuiz, child: Text('Math Quiz')),
                      DropdownMenuItem(value: TaskType.breathing60, child: Text('Breathing (60s)')),
                      DropdownMenuItem(value: TaskType.pushups, child: Text('Pushups')),
                    ],
                    onChanged: (v) async {
                      if (v == null) return;
                      final newSettings = s.copyWith(defaultTask: taskTypeToString(v));
                      await SettingsRepo().save(newSettings);
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text('Default Unlock Minutes'),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    onSubmitted: (val) async {
                      final minutes = int.tryParse(val) ?? s.defaultUnlockMinutes;
                      final newS = s.copyWith(defaultUnlockMinutes: minutes);
                      await SettingsRepo().save(newS);
                    },
                  ),
                  const SizedBox(height: 24),
                  const Text('iOS URL Schemes (per app)'),
                  FutureBuilder<Map<String, String>>(
                    future: SettingsRepo().loadUrlSchemes(),
                    builder: (context, snapMap) {
                      final map = snapMap.data ?? {};
                      return Column(
                        children: map.keys.map((k) {
                          final ctrl = TextEditingController(text: map[k]);
                          return Row(children: [
                            Expanded(child: Text(k)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: ctrl,
                                decoration: const InputDecoration(hintText: 'scheme://'),
                                onSubmitted: (val) async {
                                  map[k] = val;
                                  await SettingsRepo().saveUrlSchemes(map);
                                },
                              ),
                            ),
                          ]);
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ));
  }
}
