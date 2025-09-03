import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    // Register soft-mode bridge if present
    #if canImport(Flutter)
    // ScreenTimeSoftBridge is in platform/ios; if integrated as a plugin, register here
    #endif
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
