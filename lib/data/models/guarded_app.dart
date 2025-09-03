class GuardedApp {
  final String id;
  final String displayName;
  final String platformId;
  final String? iconRef;
  final String? iosUrlScheme; // iOS soft-mode launcher
  GuardedApp(
      {required this.id,
      required this.displayName,
      required this.platformId,
      this.iconRef,
      this.iosUrlScheme});
}
