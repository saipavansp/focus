import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
                onPressed: () => GoRouter.of(context).push('/onboarding/permissions'),
                child: const Text('Grant Permissions')),
            ElevatedButton(
                onPressed: () => GoRouter.of(context).push('/onboarding/pick-apps'),
                child: const Text('Pick Apps')),
            ElevatedButton(
                onPressed: () => GoRouter.of(context).push('/onboarding/choose-task'),
                child: const Text('Choose Task & Unlock Minutes')),
          ],
        ),
      ));
}
