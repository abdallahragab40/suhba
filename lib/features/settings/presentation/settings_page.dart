import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/config/preview_approved.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/feedback/haptics.dart';
import 'package:suhba/core/format/digits.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/app_update/presentation/update_tile.dart';
import 'package:suhba/features/rating/presentation/rate_app_tile.dart';
import 'package:suhba/features/reading_plan/presentation/reading_plan_setting.dart';
import 'package:suhba/features/reminders/presentation/reminder_page.dart';
import 'package:suhba/features/settings/presentation/digit_style_controller.dart';
import 'package:suhba/features/settings/presentation/feedback_tile.dart';
import 'package:suhba/features/settings/presentation/personal_data_section.dart';
import 'package:suhba/features/settings/presentation/reading_settings.dart';
import 'package:suhba/features/settings/presentation/settings_storage_notice.dart';
import 'package:suhba/features/settings/presentation/theme_mode_controller.dart';
import 'package:suhba/features/support/presentation/support_tile.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_tile.dart';
import 'package:suhba/shared/content/providers.dart';

/// Settings (S12): «مكتبتي» first (since 2.5 it is no longer a tab), then
/// appearance, reading, and about the content. Everything is saved on the
/// device.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final mode = ref.watch(themeModeProvider);
    final digits = ref.watch(digitStyleProvider);
    final size = ref.watch(readingTextSizeProvider);
    final haptics = ref.watch(hapticsEnabledProvider);
    final manifest = ref.watch(contentManifestProvider).value;
    final version = ref.watch(appVersionProvider).value;

    Widget group(String title) => Padding(
      padding: const EdgeInsetsDirectional.only(
        top: AppSpacing.lg,
        bottom: AppSpacing.xs,
      ),
      child: Semantics(
        header: true,
        child: Text(title, style: SuhbaTextStyles.of(context).kicker),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.tabSettings),
        // Opened above the tabs; if nothing is under it (a direct link),
        // back still leads somewhere.
        leading: context.canPop()
            ? null
            : BackButton(onPressed: () => context.go(AppRoutes.home)),
      ),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.gutter,
          0,
          AppSpacing.gutter,
          AppSpacing.xxl,
        ),
        children: [
          const SettingsStorageNotice(),
          const SizedBox(height: AppSpacing.sm),
          const UpdateTile(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.bookmarks_outlined),
            title: Text(l10n.tabSaved),
            subtitle: Text(l10n.settingsLibrarySubtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.library),
          ),
          group(l10n.settingsAppearance),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto_outlined),
                label: Text(l10n.themeShortSystem),
                tooltip: l10n.themeModeSystem,
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode_outlined),
                label: Text(l10n.themeShortLight),
                tooltip: l10n.themeModeLight,
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode_outlined),
                label: Text(l10n.themeShortDark),
                tooltip: l10n.themeModeDark,
              ),
            ],
            showSelectedIcon: false,
            selected: {mode},
            onSelectionChanged: (s) {
              Haptics.selection(context);
              ref.read(themeModeProvider.notifier).select(s.single);
            },
          ),
          const SizedBox(height: AppSpacing.sm),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: const Icon(Icons.vibration),
            title: Text(l10n.settingsHaptics),
            subtitle: Text(
              haptics && !(ref.watch(phoneAllowsHapticsProvider).value ?? true)
                  ? l10n.settingsHapticsPhoneOff
                  : l10n.settingsHapticsHint,
            ),
            value: haptics,
            onChanged: (on) {
              ref.read(hapticsEnabledProvider.notifier).select(on);
              // Turning it on answers with the feeling itself.
              if (on) Haptics.tap(context);
            },
          ),
          group(l10n.settingsReading),
          Text(l10n.readerTextSize(format.integer(size.round()))),
          Slider(
            value: size,
            min: ReadingTextSizeController.min,
            max: ReadingTextSizeController.max,
            divisions:
                (ReadingTextSizeController.max - ReadingTextSizeController.min)
                    .round(),
            label: format.integer(size.round()),
            onChanged: (v) {
              if (v != size) Haptics.selection(context);
              ref.read(readingTextSizeProvider.notifier).select(v);
            },
          ),
          Text(
            l10n.readerTextSample,
            style: SuhbaTextStyles.of(context).reading.copyWith(fontSize: size),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.readerDigits),
          const SizedBox(height: AppSpacing.xs),
          SegmentedButton<DigitStyle>(
            segments: [
              ButtonSegment(
                value: DigitStyle.arabicIndic,
                label: Text(l10n.digitsArabicIndic),
              ),
              ButtonSegment(
                value: DigitStyle.western,
                label: Text(l10n.digitsWestern),
              ),
            ],
            selected: {digits},
            onSelectionChanged: (s) {
              Haptics.selection(context);
              ref.read(digitStyleProvider.notifier).select(s.single);
            },
          ),
          group(l10n.reminderGroup),
          const ReadingPlanSetting(),
          const ReminderSettingsTile(),
          group(l10n.settingsYourData),
          const PersonalDataSection(),
          const UsageDataTile(),
          group(l10n.settingsContent),
          if (manifest != null)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(
                // A technical identifier, in the reader's digits.
                l10n.settingsContentVersion(
                  format.digits(manifest.contentVersion),
                ),
              ),
              subtitle: Text(
                // The debug preview says so: nothing here was reviewed.
                previewApproved
                    ? l10n.settingsChannelPreview
                    : manifest.isDraft
                    ? l10n.settingsChannelDraft
                    : l10n.settingsChannelPublished,
              ),
            ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.info_outline),
            title: Text(l10n.settingsAbout),
            subtitle: version == null
                ? null
                : Text(l10n.aboutVersion(format.digits(version))),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.about),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.menu_book_outlined),
            title: Text(l10n.settingsSources),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.sourcesDirectory),
          ),
          const FeedbackTile(),
          const RateAppTile(),
          const SupportTile(),
        ],
      ),
    );
  }
}
