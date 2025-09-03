# discipline_os (Discipline OS) — v0.1

Cross-platform Flutter app that places a short task gate before opening guarded apps. Android v1 includes hard-lock scaffolding; iOS ships soft mode.

Setup

- Install Flutter SDK (channel stable), Android Studio and Xcode for iOS builds.
- From project root:

```pwsh
flutter pub get
flutter analyze
flutter test
```

Run (Android device):

```pwsh
flutter run -d android
Run (iOS simulator):

```pwsh
flutter run -d ios
```

Permissions:
- Android: enable Accessibility service and Usage Access; the app will prompt via the Permissions screen.
- iOS: soft mode; no ScreenTime entitlements required for v1.

Known limitations
```

Known limitations

- iOS: Soft mode only in v1. No FamilyControls entitlement integration shipped.
- Pushups task: Pose detection is stubbed; integrate google_mlkit_pose_detection for production.
# focus_application

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
