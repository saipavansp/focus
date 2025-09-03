import 'package:flutter/material.dart';
import '../../data/repos/rules_repo.dart';
import 'package:go_router/go_router.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Challenges')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
          future: RulesRepo().listRules(),
          builder: (context, snap) {
            final rules = snap.data ?? [];
            if (rules.isEmpty) {
              return const Center(child: Text('No challenges yet. Add one from Home (+).'));
            }
            return ListView(
              children: rules
                  .map((r) => ListTile(
                        title: Text(r['platformId'] as String),
                        subtitle: Text('Pushups: ${r['reps']} reps • Pending'),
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


