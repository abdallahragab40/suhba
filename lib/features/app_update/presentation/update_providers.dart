import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/app_update/domain/app_update.dart';

/// The device's store. None unless bootstrap sets it, so tests ask nobody.
final updateStoreProvider = Provider<UpdateStore?>((ref) => null);

/// The newer version in the store, if any. The store is asked once, when the
/// app starts.
final newerVersionProvider = FutureProvider<String?>(
  (ref) async => ref.watch(updateStoreProvider)?.newerVersion(),
);

/// The newer version to open the update page for in this run of the app:
/// none if it was announced lately.
final updateToAnnounceProvider = FutureProvider<String?>((ref) async {
  final settings = ref.watch(settingsStoreProvider);
  final now = ref.watch(clockProvider);
  final version = await ref.watch(newerVersionProvider.future);
  if (version == null) return null;
  final announce = shouldAnnounceUpdate(
    version: version,
    last: decodeUpdateNotice(settings.getString(SettingsKeys.updateNotice)),
    now: now(),
  );
  return announce ? version : null;
});

/// Records that [version] was announced now. Done when the page opens, so
/// leaving it in any way counts as «لاحقًا».
Future<void> recordUpdateAnnounced(WidgetRef ref, String version) => ref
    .read(settingsStoreProvider)
    .setString(
      SettingsKeys.updateNotice,
      encodeUpdateNotice((version: version, at: ref.read(clockProvider)())),
    );
