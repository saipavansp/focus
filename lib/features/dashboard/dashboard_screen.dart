import 'package:flutter/material.dart';
import '../../ui/widgets/primary_button.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io' show Platform;
import '../../data/repos/settings_repo.dart';
import '../../services/lock_gate_platform.dart';

const _placeholderApps = ['com.instagram.android', 'com.facebook.katana'];

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Discipline OS')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (Platform.isIOS) ...[
              Text('Open guarded apps through here to build discipline.',
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 8),
              Expanded(
                child: FutureBuilder<List<String>>(
                  future: SettingsRepo().loadGuardedApps(),
                  builder: (context, snap) {
                    final apps = (snap.data?.isNotEmpty == true)
                        ? snap.data!
                        : _placeholderApps;
                    return ListView(
                      children: apps
                          .map((p) => ListTile(
                                title: Text(p),
                                subtitle: FutureBuilder<int>(
                                  future: MethodChannelLockGate().getScreenTime(p),
                                  builder: (context, st) {
                                    final ms = st.data ?? 0;
                                    final mins = (ms / 60000).floor();
                                    return Text('Screen time today: ${mins}m');
                                  },
                                ),
                                trailing: ElevatedButton(
                                  child: const Text('Open (guarded)'),
                                  onPressed: () async {
                                    final ok = await Navigator.of(context)
                                        .push<bool>(MaterialPageRoute(
                                            builder: (_) => const _GateRouteShim()));
                                    if (ok == true) {
                                      final uri = await _urlForFromSettings(p);
                                      if (uri != null && await canLaunchUrl(uri)) {
                                        await launchUrl(uri);
                                      }
                                    }
                                  },
                                ),
                              ))
                          .toList(),
                    );
                  },
                ),
              ),
            ] else ...[
              const Text('Guarded apps (example):'),
              ..._placeholderApps.map((p) => ListTile(
                    title: Text(p),
                    trailing: ElevatedButton(
                      child: const Text('Open (guarded)'),
                      onPressed: () {
                        GoRouter.of(context).go('/gate?app=$p');
                      },
                    ),
                  )),
            ],
            const SizedBox(height: 24),
            PrimaryButton(
                label: 'Onboarding',
                onPressed: () => GoRouter.of(context).go('/onboarding')), // placeholder
          ],
        ),
      ),
    );
  }
}

class _GateRouteShim extends StatelessWidget {
  const _GateRouteShim({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    Future.microtask(() async {
      final res = await Navigator.of(context)
          .push<bool>(MaterialPageRoute(builder: (_) => const _GateWrapper()));
      Navigator.of(context).maybePop(res ?? false);
    });
    return const Scaffold(body: SizedBox());
  }
}

class _GateWrapper extends StatelessWidget {
  const _GateWrapper({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    GoRouter.of(context).go('/gate?app=soft');
    return const Scaffold(body: SizedBox());
  }
}

Future<Uri?> _urlForFromSettings(String platformId) async {
  final map = await SettingsRepo().loadUrlSchemes();
  final val = map[platformId];
  if (val != null && val.isNotEmpty) return Uri.parse(val);
  // fallback heuristics
  if (platformId.contains('instagram')) return Uri.parse('instagram://app');
  if (platformId.contains('facebook')) return Uri.parse('fb://profile');
  if (platformId.contains('twitter') || platformId.contains('x.')) return Uri.parse('twitter://');
  if (platformId.contains('tiktok')) return Uri.parse('snssdk1180://');
  if (platformId.contains('youtube')) return Uri.parse('youtube://');
  return null;
}
