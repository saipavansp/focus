import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/repos/settings_repo.dart';

class ProfessionScreen extends StatefulWidget {
  const ProfessionScreen({Key? key}) : super(key: key);
  @override
  State<ProfessionScreen> createState() => _ProfessionScreenState();
}

class _ProfessionScreenState extends State<ProfessionScreen> {
  String? _selected;
  final _options = const ['Student', 'Engineer', 'Designer', 'Healthcare', 'Self-employed', 'Other'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your profession')),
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
                      await SettingsRepo().setOnboardingProfession(_selected!);
                      await SettingsRepo().setOnboardingCompleted(true);
                      if (mounted) GoRouter.of(context).push('/onboarding/permissions');
                    },
              child: const Text('Next'))
        ],
      ),
    );
  }
}


