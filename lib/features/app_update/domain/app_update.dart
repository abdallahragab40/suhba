import 'dart:convert';

/// The device's store, asked whether it has a newer version of the app.
abstract interface class UpdateStore {
  /// The newer version the store offers this device, or null when there is
  /// none or the store cannot be reached. Google Play names it by its
  /// version code, the App Store by its version.
  Future<String?> newerVersion();

  /// Opens the app's page in the store; false if it could not be opened.
  Future<bool> openStorePage();
}

/// How long «لاحقًا» holds for one version; a newer version is announced
/// at once.
const updateReminderInterval = Duration(days: 3);

/// When a version was last announced, as the settings store keeps it.
typedef UpdateNotice = ({String version, DateTime at});

String encodeUpdateNotice(UpdateNotice notice) =>
    '${notice.version}|${notice.at.toIso8601String()}';

UpdateNotice? decodeUpdateNotice(String? raw) {
  final parts = raw?.split('|');
  if (parts == null || parts.length != 2) return null;
  final at = DateTime.tryParse(parts[1]);
  return at == null ? null : (version: parts[0], at: at);
}

/// Whether to announce [version] at [now], given the [last] announcement.
bool shouldAnnounceUpdate({
  required String version,
  required UpdateNotice? last,
  required DateTime now,
}) {
  if (last == null || last.version != version) return true;
  final since = now.difference(last.at);
  // A clock set back must not silence the notice for good.
  return since.isNegative || since >= updateReminderInterval;
}

/// The version in an App Store lookup answer ([body]) if it is newer than
/// [installed] and runs on [system], this device's iOS version.
String? newerAppStoreVersion({
  required String body,
  required String installed,
  required String system,
}) {
  final Object? json;
  try {
    json = jsonDecode(body);
  } on FormatException {
    return null;
  }
  if (json case {
    'results': [
      {'version': final String version} && final Map<String, Object?> app,
      ...,
    ],
  }) {
    final minimum = app['minimumOsVersion'];
    if (minimum is String && compareVersions(system, minimum) < 0) return null;
    return compareVersions(version, installed) > 0 ? version : null;
  }
  return null;
}

/// Compares dotted versions number by number: 2.10 is after 2.9, and 2.5
/// equals 2.5.0.
int compareVersions(String a, String b) {
  List<int> numbers(String v) => [
    for (final part in v.split('.')) int.tryParse(part) ?? 0,
  ];
  final left = numbers(a), right = numbers(b);
  for (var i = 0; i < left.length || i < right.length; i++) {
    final order = (i < left.length ? left[i] : 0).compareTo(
      i < right.length ? right[i] : 0,
    );
    if (order != 0) return order;
  }
  return 0;
}
