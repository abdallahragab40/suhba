import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/app_update/presentation/open_store_page.dart';
import 'package:suhba/features/app_update/presentation/update_providers.dart';

/// Settings: the newer version in the store, for as long as there is one, so
/// a reader who chose «لاحقًا» can still find it. Hidden otherwise.
class UpdateTile extends ConsumerWidget {
  const UpdateTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(newerVersionProvider).value == null) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.system_update_outlined),
      title: Text(l10n.updateKicker),
      subtitle: Text(l10n.updateFrom(updateStoreName)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => openStorePage(context, ref),
    );
  }
}
