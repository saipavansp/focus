class Settings {
  final String defaultTask;
  final int defaultUnlockMinutes;
  final bool androidHardMode;
  final bool onboardingCompleted;
  final String? goal;
  final String? motivation;
  final String? ageGroup;
  final String? profession;
  const Settings(
      {this.defaultTask = 'mathQuiz',
      this.defaultUnlockMinutes = 15,
      this.androidHardMode = false,
      this.onboardingCompleted = false,
      this.goal,
      this.motivation,
      this.ageGroup,
      this.profession});

  Settings copyWith({String? defaultTask, int? defaultUnlockMinutes, bool? androidHardMode}) {
    return Settings(
      defaultTask: defaultTask ?? this.defaultTask,
      defaultUnlockMinutes: defaultUnlockMinutes ?? this.defaultUnlockMinutes,
      androidHardMode: androidHardMode ?? this.androidHardMode,
      onboardingCompleted: onboardingCompleted,
      goal: goal,
      motivation: motivation,
      ageGroup: ageGroup,
      profession: profession,
    );
  }
}
