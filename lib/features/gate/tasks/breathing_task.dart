import 'dart:async';
import 'package:flutter/material.dart';
import 'task_base.dart';

class BreathingTask implements Task {
  @override
  Future<TaskResult> run(BuildContext context, TaskConfig config) async {
    final seconds = config.seconds;
    final completer = Completer<TaskResult>();
    // show full screen timer
    await Navigator.of(context).push(MaterialPageRoute(
        builder: (c) => _BreathingScreen(
            seconds: seconds,
            onComplete: () => completer.complete(TaskResult(true, performance: seconds, maxMetric: seconds)))));
    return completer.future;
  }
}

class _BreathingScreen extends StatefulWidget {
  final int seconds;
  final VoidCallback onComplete;
  const _BreathingScreen(
      {Key? key, required this.seconds, required this.onComplete})
      : super(key: key);

  @override
  State<_BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<_BreathingScreen> {
  late int _remaining;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _remaining = widget.seconds;
    _t = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() => _remaining--);
      if (_remaining <= 0) {
        t.cancel();
        widget.onComplete();
        Navigator.of(context).pop();
      }
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Breathing', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          Text('$_remaining', style: Theme.of(context).textTheme.displayLarge)
        ]),
      ),
    );
  }
}
