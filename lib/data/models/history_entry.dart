class HistoryEntry {
  final DateTime dateTime;
  final String appId;
  final String taskType;
  final int durationSecs;
  final bool success;
  HistoryEntry(
      {required this.dateTime,
      required this.appId,
      required this.taskType,
      required this.durationSecs,
      required this.success});
}
