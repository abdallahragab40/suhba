import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/features/rating/presentation/rating_providers.dart'
    show appStoreId;

/// The app works offline and sends no reader's data anywhere; the privacy text
/// relies on it. These guard against a network capability creeping in.
void main() {
  test('the release Android manifest does not request network access', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    // The billing library asks for it, so it must be taken out by name.
    expect(
      [
        for (final tag in RegExp('<uses-permission[^>]*>').allMatches(manifest))
          if (tag[0]!.contains('android.permission.INTERNET')) tag[0],
      ],
      [contains('tools:node="remove"')],
    );
  });

  // The feedback tile hands a mailto link to the user's mail app; the app
  // itself sends nothing. It is the only place allowed to use url_launcher.
  const feedbackTile = 'lib/features/settings/presentation/feedback_tile.dart';

  test('no app code opens network connections', () {
    final network = RegExp(
      r'''HttpClient|WebSocket|Socket\.connect|package:http/|package:dio/'''
      r'''|NetworkImage|Image\.network''',
    );
    final launcher = RegExp('package:url_launcher/');
    final offenders = [
      for (final f in Directory('lib').listSync(recursive: true))
        if (f is File && f.path.endsWith('.dart'))
          if (network.hasMatch(f.readAsStringSync()) ||
              (launcher.hasMatch(f.readAsStringSync()) &&
                  f.path != feedbackTile))
            f.path,
    ];
    expect(offenders, isEmpty);
  });

  // Android asks the Play Store app; Apple has no such service, so the iOS
  // app makes this one request itself (lib/features/app_update).
  test('the only request iOS makes is for the latest version', () {
    final swift = [
      for (final f in Directory('ios/Runner').listSync())
        if (f is File && f.path.endsWith('.swift')) f.readAsStringSync(),
    ].join();
    expect(
      [for (final m in RegExp('https?://[^"]*').allMatches(swift)) m[0]],
      [r'https://itunes.apple.com/lookup?id=\(appStoreId)'],
    );
    expect('URLSession('.allMatches(swift), hasLength(1));
    expect(swift, contains('appStoreId = "$appStoreId"'));
  });

  test('the feedback tile launches only a mailto link', () {
    final source = File(feedbackTile).readAsStringSync();
    expect(source, contains("scheme: 'mailto'"));
    expect(source, isNot(contains('http')));
    expect(RegExp(r'launchUrl\(').allMatches(source), hasLength(1));
  });
}
