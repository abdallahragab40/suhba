import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:suhba/features/app_update/domain/app_update.dart';

/// Google Play on Android, the App Store on iOS, through the app's own
/// native code (MainActivity.kt, AppDelegate.swift).
///
/// On Android the Play Store app looks for the update, so the app still has
/// no Internet permission. Apple has no such service: on iOS the app asks
/// Apple's public lookup for its own latest version. That is the app's only
/// network request, and it carries nothing but the app's Apple ID.
class DeviceUpdateStore implements UpdateStore {
  const DeviceUpdateStore();

  static const channel = MethodChannel('suhba/update');

  @override
  Future<String?> newerVersion() async {
    try {
      switch (defaultTargetPlatform) {
        case TargetPlatform.android:
          final code = await channel.invokeMethod<int>('availableVersionCode');
          return code?.toString();
        case TargetPlatform.iOS:
          final answer = await channel.invokeMapMethod<String, String>(
            'lookup',
          );
          if (answer case {
            'body': final String body,
            'system': final String system,
          }) {
            return newerAppStoreVersion(
              body: body,
              installed: (await PackageInfo.fromPlatform()).version,
              system: system,
            );
          }
          return null;
        case _:
          return null;
      }
    } on Object catch (error) {
      // Offline, or not installed from the store: nothing to announce.
      debugPrint('Update check unavailable: $error');
      return null;
    }
  }

  @override
  Future<bool> openStorePage() async {
    try {
      return await channel.invokeMethod<bool>('openStorePage') ?? false;
    } on Object catch (error) {
      debugPrint('Store page unavailable: $error');
      return false;
    }
  }
}
