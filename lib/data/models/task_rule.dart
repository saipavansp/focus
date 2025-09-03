import '../../features/gate/tasks/task_types.dart';
import '../../features/gate/tasks/task_base.dart';

class TaskRule {
  final String appId;
  final TaskType taskType;
  final TaskConfig config;
  final int unlockMinutes;
  TaskRule(
      {required this.appId,
      required this.taskType,
      required this.config,
      this.unlockMinutes = 15});
}
