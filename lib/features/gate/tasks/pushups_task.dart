import 'package:flutter/material.dart';
import 'task_base.dart';
import '../pose/pose_counter.dart';
import '../pose/pushup_counter_screen.dart';

class PushupsTask implements Task {
  @override
  Future<TaskResult> run(BuildContext context, TaskConfig config) async {
    try {
      final reps = await Navigator.of(context).push<int>(MaterialPageRoute(
          builder: (_) => PushupCounterScreen(targetReps: config.reps)));
      final counted = reps ?? 0;
      if (counted >= config.reps) {
        return TaskResult(true, performance: counted, maxMetric: config.reps);
      }
    } catch (_) {}
    // Fallback to simple counter if camera/ML fails
    final counter = PoseCounter();
    final reps = await counter.countPushups(targetReps: config.reps);
    return TaskResult(reps >= config.reps, performance: reps, maxMetric: config.reps);
  }
}
