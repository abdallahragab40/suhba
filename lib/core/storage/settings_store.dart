import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Small key–value storage for user settings. Reads are synchronous (the
/// values are cached), so settings are ready on the first frame.
abstract interface class SettingsStore {
  String? getString(String key);
  double? getDouble(String key);
  Future<void> setString(String key, String value);
  Future<void> setDouble(String key, double value);
}

/// The app's settings store. In-memory unless bootstrap overrides it with
/// [PrefsSettingsStore], so tests need no setup.
final settingsStoreProvider = Provider<SettingsStore>(
  (ref) => MemorySettingsStore(),
);

/// Setting keys, in one place.
abstract final class SettingsKeys {
  static const readingReminder = 'readingReminder';
  static const themeMode = 'themeMode';
  static const digitStyle = 'digitStyle';
  static const readingTextSize = 'readingTextSize';

  /// The readers' page tone: 'app' (the default) or 'warmPaper'.
  static const readerTone = 'readerTone';

  /// Touch feedback: 'on' (the default) or 'off'.
  static const haptics = 'haptics';

  /// The content build that saved items and positions were last checked
  /// against (see `reconcileUserData`).
  static const reconciledContent = 'reconciledContent';

  /// Set once the welcome screens have been seen (or skipped).
  static const welcomeSeen = 'welcomeSeen';

  /// Question keys the quiz asked lately (a JSON list).
  static const quizRecent = 'quizRecent';

  /// The best quiz score in a mode (a `QuizMode` name). Each
  /// mode's key must also be in [all].
  static String quizBest(String mode) => 'quizBest.$mode';

  /// The rating prompt (see `decideRatingPrompt`): achievements already
  /// seen, kinds already asked about (JSON lists), and when it last asked.
  static const ratingKnown = 'ratingKnown';
  static const ratingAsked = 'ratingAsked';
  static const ratingLastAsked = 'ratingLastAsked';

  /// Listening: the speed, and where each track was left (JSON, seconds).
  static const narrationSpeed = 'narrationSpeed';
  static const narrationPlaces = 'narrationPlaces';

  /// Whether films show their captions: 'on' (the default) or 'off'.
  static const filmCaptions = 'filmCaptions';

  /// The Ramadan and Eid notifications: 'on' or 'off'; unset, they follow
  /// the daily reminder.
  static const seasonNotices = 'seasonNotices';

  /// The Hijri year whose Ramadan card was hidden from Home.
  static const ramadanHidden = 'ramadanHidden';

  /// 'true' while the film at the top of a page is hidden.
  static const overviewHidden = 'overviewHidden';
  static const seerahFilmHidden = 'seerahFilmHidden';
  static const companionsFilmHidden = 'companionsFilmHidden';
  static const prophetsFilmHidden = 'prophetsFilmHidden';

  /// '1' while a gift's payment may still need finishing with the store.
  static const supportUnfinished = 'supportUnfinished';

  /// The newer version last announced, and when (see `UpdateNotice`).
  static const updateNotice = 'updateNotice';

  /// Whether usage data and crash reports may be sent: 'on', 'off' or
  /// 'young' (see `UsageChoice`); unset, the reader has not been asked.
  static const usageData = 'usageData';

  /// Every key the app stores. The device refuses to read or write any
  /// other, so a key left out here breaks whatever uses it.
  static const all = {
    overviewHidden,
    seerahFilmHidden,
    companionsFilmHidden,
    prophetsFilmHidden,
    supportUnfinished,
    updateNotice,
    usageData,
    narrationSpeed,
    narrationPlaces,
    filmCaptions,
    seasonNotices,
    ramadanHidden,
    ratingKnown,
    ratingAsked,
    ratingLastAsked,
    readingReminder,
    themeMode,
    digitStyle,
    readingTextSize,
    readerTone,
    haptics,
    reconciledContent,
    welcomeSeen,
    quizRecent,
    'quizBest.mixed',
    'quizBest.companions',
    'quizBest.seerah',
    'quizBest.prophets',
  };
}

/// Refuses a key missing from [SettingsKeys.all], as [PrefsSettingsStore]
/// does on a device, so a test fails where the app would.
class MemorySettingsStore implements SettingsStore {
  final _values = <String, Object>{};

  String _known(String key) => SettingsKeys.all.contains(key)
      ? key
      : throw ArgumentError.value(key, 'key', 'Not in SettingsKeys.all');

  @override
  String? getString(String key) => _values[_known(key)] as String?;

  @override
  double? getDouble(String key) => _values[_known(key)] as double?;

  @override
  Future<void> setString(String key, String value) async =>
      _values[_known(key)] = value;

  @override
  Future<void> setDouble(String key, double value) async =>
      _values[_known(key)] = value;
}

/// Stands in for the device's settings when they could not be opened: in
/// memory, until [retry] opens them after all.
class TemporarySettingsStore extends MemorySettingsStore {
  TemporarySettingsStore(this._open);

  final Future<SettingsStore> Function() _open;
  SettingsStore? _saved;

  bool get temporary => _saved == null;

  /// Records of this run that replace the saved ones: a payment opened now
  /// must still be finished, and imported data still checked.
  static const _carried = {
    SettingsKeys.supportUnfinished,
    SettingsKeys.reconciledContent,
  };

  /// Opens the saved settings; throws if that fails again. What is saved
  /// wins over what was set meanwhile, which started from the defaults:
  /// nothing saved is lost. Only what was never saved is taken over.
  Future<void> retry() async {
    if (!temporary) return;
    final saved = await _open();
    for (final MapEntry(:key, :value) in _values.entries.toList()) {
      switch (value) {
        case final String text
            when _carried.contains(key) || saved.getString(key) == null:
          await saved.setString(key, text);
        case final double number when saved.getDouble(key) == null:
          await saved.setDouble(key, number);
      }
    }
    _saved = saved;
  }

  @override
  String? getString(String key) => switch (_saved) {
    final saved? => saved.getString(key),
    null => super.getString(key),
  };

  @override
  double? getDouble(String key) => switch (_saved) {
    final saved? => saved.getDouble(key),
    null => super.getDouble(key),
  };

  @override
  Future<void> setString(String key, String value) => switch (_saved) {
    final saved? => saved.setString(key, value),
    null => super.setString(key, value),
  };

  @override
  Future<void> setDouble(String key, double value) => switch (_saved) {
    final saved? => saved.setDouble(key, value),
    null => super.setDouble(key, value),
  };
}

/// [SettingsStore] over shared_preferences, on the device only.
class PrefsSettingsStore implements SettingsStore {
  PrefsSettingsStore(this._prefs);

  static Future<PrefsSettingsStore> open() async => PrefsSettingsStore(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: SettingsKeys.all,
      ),
    ),
  );

  final SharedPreferencesWithCache _prefs;

  @override
  String? getString(String key) => _prefs.getString(key);

  @override
  double? getDouble(String key) => _prefs.getDouble(key);

  @override
  Future<void> setString(String key, String value) =>
      _prefs.setString(key, value);

  @override
  Future<void> setDouble(String key, double value) =>
      _prefs.setDouble(key, value);
}
