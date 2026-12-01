import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/rating/presentation/rating_providers.dart';

/// Settings: opens the app's store page to rate it: Google Play on
/// Android, the App Store on iOS (which includes the iOS app running on an
/// Apple silicon Mac). Hidden elsewhere, where there is no store page.
class RateAppTile extends ConsumerWidget {
  const RateAppTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final hint = switch (defaultTargetPlatform) {
      TargetPlatform.android => l10n.rateAppHint,
      TargetPlatform.iOS || TargetPlatform.macOS => l10n.rateAppHintAppStore,
      _ => null,
    };
    if (hint == null) return const SizedBox.shrink();
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.star_outline),
      title: Text(l10n.rateAppTitle),
      subtitle: Text(hint),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => ref.read(ratingServiceProvider).openStoreListing(),
    );
  }
}
