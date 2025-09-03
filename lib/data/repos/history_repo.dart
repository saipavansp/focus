import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/history_entry.dart';

class HistoryRepo {
  static const _kHistory = 'history_entries';

  Future<List<HistoryEntry>> loadAll() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getStringList(_kHistory) ?? [];
    return raw.map((r) {
      final m = json.decode(r) as Map<String, dynamic>;
      return HistoryEntry(
        dateTime: DateTime.parse(m['dateTime'] as String),
        appId: m['appId'] as String,
        taskType: m['taskType'] as String,
        durationSecs: m['durationSecs'] as int,
        success: m['success'] as bool,
      );
    }).toList();
  }

  Future<void> add(HistoryEntry e) async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_kHistory) ?? [];
    final m = {
      'dateTime': e.dateTime.toIso8601String(),
      'appId': e.appId,
      'taskType': e.taskType,
      'durationSecs': e.durationSecs,
      'success': e.success,
    };
    list.add(json.encode(m));
    await sp.setStringList(_kHistory, list);
  }
}
