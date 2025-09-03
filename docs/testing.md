## Unit
- MathQuiz scoring (dialog IO is UI; logic sanity via widget tests where possible)
- Breathing timer completion (counts down and completes)
- PoseCounter fallback path returns target reps

## Integration
- Android: simulate Accessibility trigger -> LockActivity -> Gate -> whitelist
- iOS: soft launcher on Dashboard -> Gate -> url_launcher open

## Commands
- flutter analyze
- flutter test
- flutter run -d android
- flutter run -d ios
# Testing Plan

- Unit tests: MathQuiz scoring, Breathing timer, PoseCounter synthetic sequences.
- Integration: Android LockActivity -> Gate flow (requires device/emulator with Accessibility permissions).
- Manual E2E: onboarding, emergency unlock, streak reset, cross-day boundaries.
