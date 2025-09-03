import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/repos/settings_repo.dart';

class MotivationScreen extends StatefulWidget {
  const MotivationScreen({Key? key}) : super(key: key);
  @override
  State<MotivationScreen> createState() => _MotivationScreenState();
}

class _MotivationScreenState extends State<MotivationScreen> {
  String? _selected;
  final _options = const [
    'Reduce social media time',
    'Improve focus at work/study',
    'Lower anxiety',
    'Other'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Why this goal?')),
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
                      await SettingsRepo().setOnboardingMotivation(_selected!);
                      if (mounted) GoRouter.of(context).push('/onboarding/age');
                    },
              child: const Text('Next'))
        ],
      ),
    );
  }
}


