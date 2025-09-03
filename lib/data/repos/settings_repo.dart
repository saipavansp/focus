import 'package:shared_preferences/shared_preferences.dart';
import '../models/settings.dart';

class SettingsRepo {
  static const _kDefaultTask = 'default_task';
  static const _kUnlockMinutes = 'unlock_minutes';
  static const _kGuardedApps = 'guarded_apps';
  static const _kUrlSchemes = 'guarded_app_url_schemes';
  static const _kOnboarding = 'onboarding_completed';
  static const _kGoal = 'onboarding_goal';
  static const _kMotivation = 'onboarding_motivation';
  static const _kAgeGroup = 'onboarding_age_group';
  static const _kProfession = 'onboarding_profession';

  Future<Settings> load() async {
    final sp = await SharedPreferences.getInstance();
    final defaultTask = sp.getString(_kDefaultTask) ?? 'mathQuiz';
    final minutes = sp.getInt(_kUnlockMinutes) ?? 15;
    final ob = sp.getBool(_kOnboarding) ?? false;
    final goal = sp.getString(_kGoal);
    final motivation = sp.getString(_kMotivation);
    final ageGroup = sp.getString(_kAgeGroup);
    final profession = sp.getString(_kProfession);
    return Settings(
        defaultTask: defaultTask,
        defaultUnlockMinutes: minutes,
        onboardingCompleted: ob,
        goal: goal,
        motivation: motivation,
        ageGroup: ageGroup,
        profession: profession);
  }

  Future<void> save(Settings s) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kDefaultTask, s.defaultTask);
    await sp.setInt(_kUnlockMinutes, s.defaultUnlockMinutes);
    await sp.setBool(_kOnboarding, s.onboardingCompleted);
    if (s.goal != null) await sp.setString(_kGoal, s.goal!);
    if (s.motivation != null) await sp.setString(_kMotivation, s.motivation!);
    if (s.ageGroup != null) await sp.setString(_kAgeGroup, s.ageGroup!);
    if (s.profession != null) await sp.setString(_kProfession, s.profession!);
  }

  Future<List<String>> loadGuardedApps() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getStringList(_kGuardedApps) ?? <String>[];
  }

  Future<void> saveGuardedApps(List<String> platformIds) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setStringList(_kGuardedApps, platformIds);
  }

  // Onboarding field setters
  Future<void> setOnboardingGoal(String goal) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kGoal, goal);
  }

  Future<void> setOnboardingMotivation(String motivation) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kMotivation, motivation);
  }

  Future<void> setOnboardingAgeGroup(String ageGroup) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kAgeGroup, ageGroup);
  }

  Future<void> setOnboardingProfession(String profession) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kProfession, profession);
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_kOnboarding, completed);
  }

  Future<Map<String, String>> loadUrlSchemes() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getStringList(_kUrlSchemes) ?? <String>[];
    final map = <String, String>{};
    for (final entry in raw) {
      final parts = entry.split('=');
      if (parts.length == 2) map[parts[0]] = parts[1];
    }
    return map;
  }

  Future<void> saveUrlSchemes(Map<String, String> map) async {
    final sp = await SharedPreferences.getInstance();
    final list = map.entries.map((e) => '${e.key}=${e.value}').toList();
    await sp.setStringList(_kUrlSchemes, list);
  }
}
