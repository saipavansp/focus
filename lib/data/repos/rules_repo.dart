import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class RulesRepo {
  static const _kRules = 'challenge_rules';

  Future<void> setPushupsRule(String platformId, int reps) async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_kRules) ?? <String>[];
    final rules = list.map((e) => json.decode(e) as Map<String, dynamic>).toList();
    final idx = rules.indexWhere((r) => r['platformId'] == platformId);
    final rule = {
      'platformId': platformId,
      'taskType': 'pushups',
      'reps': reps,
    };
    if (idx >= 0) {
      rules[idx] = rule;
    } else {
      rules.add(rule);
    }
    final encoded = rules.map((r) => json.encode(r)).toList();
    await sp.setStringList(_kRules, encoded);
  }

  Future<Map<String, dynamic>?> getRule(String platformId) async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_kRules) ?? <String>[];
    for (final e in list) {
      final r = json.decode(e) as Map<String, dynamic>;
      if (r['platformId'] == platformId) return r;
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> listRules() async {
    final sp = await SharedPreferences.getInstance();
    final list = sp.getStringList(_kRules) ?? <String>[];
    return list.map((e) => json.decode(e) as Map<String, dynamic>).toList();
  }
}


