import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Shows the daily reminder while the app is open, and reports its taps.
    UNUserNotificationCenter.current().delegate = self
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // The screen stays on while a film plays (lib/features/films).
    FlutterMethodChannel(
      name: "suhba/screen", binaryMessenger: engineBridge.applicationRegistrar.messenger()
    ).setMethodCallHandler { call, result in
      UIApplication.shared.isIdleTimerDisabled = call.arguments as? Bool ?? false
      result(nil)
    }
    // A newer version in the App Store (lib/features/app_update).
    FlutterMethodChannel(
      name: "suhba/update", binaryMessenger: engineBridge.applicationRegistrar.messenger()
    ).setMethodCallHandler { call, result in
      switch call.method {
      case "lookup": Self.lookUpApp(result)
      case "openStorePage":
        UIApplication.shared.open(
          URL(string: "itms-apps://apps.apple.com/app/id\(Self.appStoreId)")!
        ) { result($0) }
      default: result(FlutterMethodNotImplemented)
      }
    }
  }

  private static let appStoreId = "6840366980"

  /// Asks Apple's public lookup for the app's own record, which names its
  /// latest version. The app's only network request: it keeps no cookies or
  /// cache and sends nothing but the app's Apple ID.
  private static func lookUpApp(_ result: @escaping FlutterResult) {
    let configuration = URLSessionConfiguration.ephemeral
    configuration.timeoutIntervalForResource = 5
    let session = URLSession(configuration: configuration)
    let url = URL(string: "https://itunes.apple.com/lookup?id=\(appStoreId)")!
    session.dataTask(with: url) { data, response, _ in
      let found = (response as? HTTPURLResponse)?.statusCode == 200
      let body = found ? data.flatMap { String(data: $0, encoding: .utf8) } : nil
      DispatchQueue.main.async {
        result(body.map { ["body": $0, "system": UIDevice.current.systemVersion] })
      }
    }.resume()
    session.finishTasksAndInvalidate()
  }
}
