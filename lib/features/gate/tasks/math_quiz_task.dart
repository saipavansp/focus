import 'dart:math';
import 'package:flutter/material.dart';
import 'task_base.dart';

class MathQuizTask implements Task {
  final _rng = Random();

  @override
  Future<TaskResult> run(BuildContext context, TaskConfig config) async {
    int correct = 0;
    for (var i = 0; i < 3; i++) {
      final a = _rng.nextInt(10) + 1;
      final b = _rng.nextInt(10) + 1;
      final ans = await _ask(context, a, b);
      if (ans == a + b) correct++;
    }
    return TaskResult(correct >= 2, performance: correct, maxMetric: 3);
  }

  Future<int?> _ask(BuildContext context, int a, int b) async {
    final controller = TextEditingController();
    final res = await showDialog<int?>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('What is $a + $b ?'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(c).pop(null),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () =>
                  Navigator.of(c).pop(int.tryParse(controller.text)),
              child: const Text('OK')),
        ],
      ),
    );
    return res;
  }
}
