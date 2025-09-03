import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../data/repos/settings_repo.dart';

class AgeScreen extends StatefulWidget {
  const AgeScreen({Key? key}) : super(key: key);
  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  String? _selected;
  final _options = const ['Under 18', '18-22', '23-27', '28-35', '36-45', '46+'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your age group')),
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
                      await SettingsRepo().setOnboardingAgeGroup(_selected!);
                      if (mounted) GoRouter.of(context).push('/onboarding/profession');
                    },
              child: const Text('Next'))
        ],
      ),
    );
  }
}


