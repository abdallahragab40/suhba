import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/feedback/haptics.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_controller.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_page.dart';

/// Settings: changes the answer given on [UsageDataPage].
class UsageDataTile extends ConsumerWidget {
  const UsageDataTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final choice = ref.watch(usageDataProvider);
    if (!ref.watch(analyticsProvider).available ||
        choice == UsageChoice.tooYoung) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      secondary: const Icon(Icons.insights_outlined),
      title: Text(l10n.usageDataSetting),
      subtitle: Text(l10n.usageDataSettingHint),
      value: choice == UsageChoice.agreed,
      onChanged: (on) {
        Haptics.selection(context);
        if (!on) {
          unawaited(ref.read(usageDataProvider.notifier).refuse());
          return;
        }
        // Agreeing always goes through the whole question.
        unawaited(
          Navigator.of(context, rootNavigator: true).push(
            MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: (page) =>
                  UsageDataPage(onAnswered: () => Navigator.of(page).pop()),
            ),
          ),
        );
      },
    );
  }
}
