import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/features/rating/presentation/rating_providers.dart'
    show appStoreId;

/// The app works offline and sends nothing but usage data and crash reports,
/// and those only if the reader agreed; the privacy text relies on it. These guard against
/// another network capability creeping in.
void main() {
  final manifest = File(
    'android/app/src/main/AndroidManifest.xml',
  ).readAsStringSync();

  test('Android never asks for the advertising identifier', () {
    for (final permission in [
      'com.google.android.gms.permission.AD_ID',
      'android.permission.ACCESS_ADSERVICES_AD_ID',
      'android.permission.ACCESS_ADSERVICES_ATTRIBUTION',
    ]) {
      expect(
        manifest,
        contains(
          '<uses-permission android:name="$permission" tools:node="remove" />',
        ),
      );
    }
  });

  test('Firebase is off until the app turns it on', () {
    for (final flag in [
      'firebase_data_collection_default_enabled',
      'firebase_analytics_collection_enabled',
      'firebase_crashlytics_collection_enabled',
      'google_analytics_adid_collection_enabled',
      'google_analytics_ssaid_collection_enabled',
    ]) {
      expect(manifest, contains('"$flag" android:value="false"'));
    }
    expect(
      manifest,
      matches(RegExp(r'FirebaseInitProvider"[^>]*tools:node="remove"')),
    );
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    for (final flag in [
      'FirebaseDataCollectionDefaultEnabled',
      'FIREBASE_ANALYTICS_COLLECTION_ENABLED',
      'FirebaseCrashlyticsCollectionEnabled',
      'GOOGLE_ANALYTICS_IDFV_COLLECTION_ENABLED',
    ]) {
      expect(plist, matches(RegExp('<key>$flag</key>\\s*<false/>')));
    }
    // Asking for it would mean tracking.
    expect(plist, isNot(contains('NSUserTrackingUsageDescription')));
  });

  // firebase_core starts Firebase at launch, before the reader is asked, when it
  // finds this file in the app. `flutterfire configure` adds it, and a second
  // symbol upload; take both out again.
  test('the iOS app does not carry the Firebase configuration file', () {
    final project = File(
      'ios/Runner.xcodeproj/project.pbxproj',
    ).readAsStringSync();
    expect(project, isNot(contains('GoogleService-Info.plist in Resources')));
    expect(project, isNot(contains('flutterfire upload-crashlytics-symbols')));
    expect(project, contains('upload_crash_symbols.sh'));
  });

  test('only the analytics service uses Firebase', () {
    final users = [
      for (final f in Directory('lib').listSync(recursive: true))
        if (f is File &&
            f.path.endsWith('.dart') &&
            f.path != 'lib/firebase_options.dart' &&
            RegExp(
              'package:firebase_|firebase_options.dart',
            ).hasMatch(f.readAsStringSync()))
          f.path,
    ];
    expect(users, ['lib/core/analytics/analytics_service.dart']);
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
  // app makes this one request itself, besides Firebase's (lib/features/app_update).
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
