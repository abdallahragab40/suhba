import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/storage/settings_store.dart';

/// Whether the app gives touch feedback (light vibrations); on by default.
/// Saved on the device. The phone's own haptics setting still applies.
final hapticsEnabledProvider = NotifierProvider<HapticsController, bool>(
  HapticsController.new,
);

class HapticsController extends Notifier<bool> {
  @override
  bool build() =>
      ref.read(settingsStoreProvider).getString(SettingsKeys.haptics) != 'off';

  void select(bool enabled) {
    state = enabled;
    ref
        .read(settingsStoreProvider)
        .setString(SettingsKeys.haptics, enabled ? 'on' : 'off');
  }
}

/// False when the phone's own settings silence touch feedback, so Settings
/// can say so. Asked each time Settings opens.
final phoneAllowsHapticsProvider = FutureProvider.autoDispose<bool>((
  ref,
) async {
  if (defaultTargetPlatform != TargetPlatform.android) return true;
  try {
    return await _channel.invokeMethod<bool>('phoneAllows') ?? true;
  } on Object {
    return true;
  }
});

const _channel = MethodChannel('suhba/haptics');

/// Touch feedback by meaning, so the same kind of moment always feels the
/// same. Kept quiet: a tick for choosing, a tap for doing, and a pattern
/// only for answers and achievements.
///
/// On Android the app plays the vibration itself (MainActivity): many phones
/// barely play what [HapticFeedback] asks of them there, or not at all.
abstract final class Haptics {
  /// Moving between choices: tabs, filters, segments, slider steps.
  static void selection(BuildContext context) => _play(context, _selection);

  /// Something done: saving, removing, undoing, moving to another passage.
  static void tap(BuildContext context) => _play(context, _light);

  /// A right answer: two light taps.
  static void success(BuildContext context) => _play(context, () async {
    await _light();
    await Future<void>.delayed(const Duration(milliseconds: 90));
    await _light();
  });

  /// A wrong answer: one firmer tap.
  static void error(BuildContext context) => _play(context, _medium);

  /// A finished round or a new best: a short rising pattern.
  static void celebrate(BuildContext context) => _play(context, () async {
    await _light();
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await _medium();
    await Future<void>.delayed(const Duration(milliseconds: 120));
    await _heavy();
  });

  static Future<void> _selection() =>
      _effect('selection', HapticFeedback.selectionClick);
  static Future<void> _light() => _effect('light', HapticFeedback.lightImpact);
  static Future<void> _medium() =>
      _effect('heavy', HapticFeedback.mediumImpact);
  static Future<void> _heavy() => _effect('heavy', HapticFeedback.heavyImpact);

  static Future<void> _effect(
    String kind,
    Future<void> Function() system,
  ) async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      try {
        if (await _channel.invokeMethod<bool>('play', kind) ?? false) return;
      } on Object {
        // Left to the system.
      }
    }
    await system();
  }

  static void _play(BuildContext context, Future<void> Function() effect) {
    final enabled = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(hapticsEnabledProvider);
    if (enabled) effect().ignore();
  }
}
