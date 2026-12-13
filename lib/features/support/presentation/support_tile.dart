import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/feedback/haptics.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/support/domain/support_store.dart';

/// Overridden at start-up with the device's store; null where there is none.
final supportStoreProvider = Provider<SupportStore?>((ref) => null);

/// Asked for when Settings opens, not before.
final FutureProvider<List<SupportGift>> supportGiftsProvider =
    FutureProvider.autoDispose(
      (ref) async => await ref.watch(supportStoreProvider)?.gifts() ?? const [],
    );

/// Settings: an optional gift to the developer. Hidden while the store offers
/// none.
class SupportTile extends ConsumerWidget {
  const SupportTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final gifts = ref.watch(supportGiftsProvider).value ?? const [];
    if (gifts.isEmpty) return const SizedBox.shrink();
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.volunteer_activism_outlined),
      title: Text(l10n.supportTitle),
      subtitle: Text(l10n.supportHint),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => SupportSheet(gifts: gifts),
      ),
    );
  }
}

/// The amounts, and a button that opens the store's own payment sheet.
class SupportSheet extends ConsumerStatefulWidget {
  const SupportSheet({required this.gifts, super.key});

  final List<SupportGift> gifts;

  @override
  ConsumerState<SupportSheet> createState() => _SupportSheetState();
}

class _SupportSheetState extends ConsumerState<SupportSheet> {
  late SupportGift _chosen = widget.gifts.first;
  bool _busy = false;
  bool _checking = false;

  // A gift left waiting is shown at once, also after a restart.
  late SupportOutcome? _outcome = _store.waiting
      ? SupportOutcome.pending
      : null;

  SupportStore get _store => ref.read(supportStoreProvider)!;

  void _count(SupportOutcome outcome) => ref.read(analyticsProvider).event(
    AnalyticsEvents.supportGiftResult,
    {AnalyticsParams.outcome: analyticsName(outcome)},
  );

  Future<void> _give() async {
    setState(() {
      _busy = true;
      _outcome = null;
    });
    final outcome = await _store.give(_chosen);
    if (!mounted) return;
    _count(outcome);
    setState(() {
      _busy = false;
      _outcome = outcome;
    });
  }

  /// For when the store's answer is late.
  Future<void> _recheck() async {
    setState(() => _checking = true);
    final outcome = await _store.recheck();
    if (!mounted) return;
    if (outcome != SupportOutcome.pending) _count(outcome);
    setState(() {
      _checking = false;
      _outcome = outcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colors = SuhbaColors.of(context);
    final store = defaultTargetPlatform == TargetPlatform.android
        ? 'Google Play'
        : 'App Store';
    final message = switch (_outcome) {
      SupportOutcome.pending => l10n.supportPending,
      SupportOutcome.failed => l10n.supportFailed,
      SupportOutcome.paid || SupportOutcome.cancelled || null => null,
    };
    final paid = _outcome == SupportOutcome.paid;
    // No second gift while one is unresolved.
    final waiting = _outcome == SupportOutcome.pending;

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        AppSpacing.gutter,
        0,
        AppSpacing.gutter,
        AppSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l10n.supportTitle, style: textTheme.titleLarge),
          ),
          const SizedBox(height: AppSpacing.xs),
          if (paid)
            Semantics(liveRegion: true, child: Text(l10n.supportThanks))
          else ...[
            Text(l10n.supportIntro),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: [
                for (final gift in widget.gifts)
                  ChoiceChip(
                    // Store prices are written left to right.
                    label: Text(gift.price, textDirection: TextDirection.ltr),
                    selected: gift == _chosen,
                    onSelected: _busy || waiting
                        ? null
                        : (_) {
                            Haptics.selection(context);
                            setState(() => _chosen = gift);
                          },
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.supportPayment(store),
              style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim),
            ),
          ],
          if (message != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Semantics(liveRegion: true, child: Text(message)),
          ],
          const SizedBox(height: AppSpacing.md),
          if (paid)
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(MaterialLocalizations.of(context).closeButtonLabel),
            )
          else if (!waiting)
            FilledButton.icon(
              icon: const Icon(Icons.volunteer_activism_outlined),
              label: Text(l10n.supportGive),
              onPressed: _busy ? null : () => unawaited(_give()),
            ),
          if (waiting || (_busy && !paid))
            OutlinedButton.icon(
              icon: const Icon(Icons.refresh),
              label: Text(l10n.supportRecheck),
              onPressed: _checking ? null : () => unawaited(_recheck()),
            ),
        ],
      ),
    );
  }
}
