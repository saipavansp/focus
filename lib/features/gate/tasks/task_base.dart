import 'package:flutter/material.dart';

abstract class Task {
  Future<TaskResult> run(BuildContext context, TaskConfig config);
}

class TaskConfig {
  final int reps;
  final int seconds;
  final int difficulty;
  const TaskConfig({this.reps = 10, this.seconds = 60, this.difficulty = 1});
}

class TaskResult {
  final bool completed;
  final int performance; // e.g., correct answers, seconds, reps
  final int maxMetric;   // e.g., total questions, total seconds, target reps
  const TaskResult(this.completed, {this.performance = 0, this.maxMetric = 1});
}
