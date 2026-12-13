import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/app_update/presentation/update_providers.dart';

/// The store this device updates from, by the name it goes by there.
String get updateStoreName => defaultTargetPlatform == TargetPlatform.android
    ? 'Google Play'
    : 'App Store';

/// Opens the app's page in the store, or says that it could not.
Future<void> openStorePage(BuildContext context, WidgetRef ref) async {
  final failed = AppLocalizations.of(context).updateOpenFailed;
  final messenger = ScaffoldMessenger.of(context);
  final opened = await ref.read(updateStoreProvider)?.openStorePage() ?? false;
  if (!opened) {
    messenger
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(failed)));
  }
}
