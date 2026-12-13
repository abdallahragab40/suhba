import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/storage/settings_store.dart';

/// The reader's answer about usage data and crash reports. Nothing is sent
/// unless it is [agreed].
enum UsageChoice {
  notAsked(null),
  agreed('on'),
  refused('off'),

  /// Agreed, but too young to: never sent and never asked again, so that
  /// another year cannot be tried.
  tooYoung('young');

  const UsageChoice(this.saved);
  final String? saved;

  static UsageChoice of(SettingsStore settings) {
    final saved = settings.getString(SettingsKeys.usageData);
    return values.firstWhere((c) => c.saved == saved, orElse: () => notAsked);
  }
}

final usageDataProvider = NotifierProvider<UsageDataController, UsageChoice>(
  UsageDataController.new,
);

/// Whether there is a question to put to the reader.
final askUsageDataProvider = Provider<bool>(
  (ref) =>
      ref.watch(analyticsProvider).available &&
      ref.watch(usageDataProvider) == UsageChoice.notAsked,
);

class UsageDataController extends Notifier<UsageChoice> {
  /// The highest age of consent to data processing in the EU; it also covers
  /// Google Play's Families policy (under 13).
  static const minimumAge = 16;

  @override
  UsageChoice build() => UsageChoice.of(ref.watch(settingsStoreProvider));

  Future<void> refuse() => _set(UsageChoice.refused);

  /// The year itself is neither kept nor sent. With the year alone, only a
  /// reader whose birthday cannot matter counts as old enough.
  Future<void> agree({required int birthYear}) => _set(
    ref.read(clockProvider)().year - birthYear > minimumAge
        ? UsageChoice.agreed
        : UsageChoice.tooYoung,
  );

  Future<void> _set(UsageChoice choice) async {
    state = choice;
    final analytics = ref.read(analyticsProvider);
    final switched = choice == UsageChoice.agreed
        ? analytics.enable()
        : analytics.disable();
    await ref
        .read(settingsStoreProvider)
        .setString(SettingsKeys.usageData, choice.saved!);
    await switched;
  }
}
