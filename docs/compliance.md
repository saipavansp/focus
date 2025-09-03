# Store Compliance Notes

- Android: AccessibilityService and Usage Access are used to provide a wellness/productivity gate. The app provides clear disclosure during onboarding and links to Accessibility settings. No deceptive behavior.
- iOS: Soft Mode shipped in v1. Hard Mode uses FamilyControls and DeviceActivity but is behind an entitlement flag. If entitlement missing, native bridge returns {code: "entitlement_missing"}.
- Privacy: All pose/frame processing runs on device. No camera frames are uploaded.

Additional notes:
- Usage Access on Android is also used to compute local screen time per guarded app.
- Camera permission justification: used only to count pushups locally; users can choose non-camera tasks.