import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/feedback/haptics.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/reminders/presentation/reminder_providers.dart';
import 'package:suhba/features/settings/presentation/digit_style_controller.dart';
import 'package:suhba/features/settings/presentation/reading_settings.dart';
import 'package:suhba/features/settings/presentation/theme_mode_controller.dart';
import 'package:suhba/features/welcome/presentation/welcome_controller.dart';

/// Whether the saved settings could not be opened, so that the defaults are
/// in use and changes last only until the app closes.
final settingsAreTemporaryProvider =
    NotifierProvider<SettingsStorageController, bool>(
      SettingsStorageController.new,
    );

class SettingsStorageController extends Notifier<bool> {
  @override
  bool build() => switch (ref.watch(settingsStoreProvider)) {
    final TemporarySettingsStore store => store.temporary,
    _ => false,
  };

  /// Tries to open the saved settings again, and applies them. Whether it
  /// worked.
  Future<bool> retry() async {
    final store = ref.read(settingsStoreProvider);
    if (store is! TemporarySettingsStore) return true;
    try {
      await store.retry();
    } on Object {
      return false;
    }
    if (!ref.mounted) return true;
    state = false;
    // What was read from the defaults at the start.
    ref
      ..invalidate(themeModeProvider)
      ..invalidate(digitStyleProvider)
      ..invalidate(readingTextSizeProvider)
      ..invalidate(readerToneProvider)
      ..invalidate(hapticsEnabledProvider)
      ..invalidate(welcomeProvider);
    // The reminder was read as off, and so taken off the phone's schedule.
    unawaited(ref.read(reminderProvider.notifier).synchronize());
    return true;
  }
}

/// Home and Settings: says that the settings are temporary, with a button to
/// try again. Nothing while they are saved as usual.
class SettingsStorageNotice extends ConsumerStatefulWidget {
  const SettingsStorageNotice({super.key});

  @override
  ConsumerState<SettingsStorageNotice> createState() =>
      _SettingsStorageNoticeState();
}

class _SettingsStorageNoticeState extends ConsumerState<SettingsStorageNotice> {
  bool _trying = false;

  Future<void> _retry() async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.maybeOf(context);
    setState(() => _trying = true);
    final restored = await ref
        .read(settingsAreTemporaryProvider.notifier)
        .retry();
    messenger?.showSnackBar(
      SnackBar(
        content: Text(
          restored ? l10n.settingsRestored : l10n.settingsTemporaryStill,
        ),
      ),
    );
    if (mounted) setState(() => _trying = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(settingsAreTemporaryProvider)) {
      return const SizedBox.shrink();
    }
    final colors = SuhbaColors.of(context);
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colors.draftSurface,
          borderRadius: const BorderRadius.all(AppRadii.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, color: colors.draft),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      l10n.settingsTemporary,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: colors.draft),
                    ),
                  ),
                  TextButton(
                    onPressed: _trying ? null : () => unawaited(_retry()),
                    child: Text(l10n.settingsTemporaryRetry),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
