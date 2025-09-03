import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/repos/settings_repo.dart';

class GoalScreen extends StatefulWidget {
  const GoalScreen({Key? key}) : super(key: key);
  @override
  State<GoalScreen> createState() => _GoalScreenState();
}

class _GoalScreenState extends State<GoalScreen> {
  String? _selected;
  final _options = const ['Be present', 'Find calm', 'Find focus', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your primary goal')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ..._options.map((o) => RadioListTile<String>(
              title: Text(o),
              value: o,
              groupValue: _selected,
              onChanged: (v) => setState(() => _selected = v))),
          const SizedBox(height: 16),
          ElevatedButton(
              onPressed: _selected == null
                  ? null
                  : () async {
                      await SettingsRepo().setOnboardingGoal(_selected!);
                      if (mounted) GoRouter.of(context).push('/onboarding/motivation');
                    },
              child: const Text('Next'))
        ],
      ),
    );
  }
}


