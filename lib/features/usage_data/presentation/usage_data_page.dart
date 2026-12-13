import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/design_system/tokens/typography.dart';
import 'package:suhba/core/format/digits.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/usage_data/presentation/usage_data_controller.dart';

/// Puts the question over [child] until it is answered. The app stays
/// mounted beneath, so a journey chosen on the welcome screens still opens.
class UsageDataGate extends ConsumerWidget {
  const UsageDataGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(analyticsProvider).available) return child;
    final asking = ref.watch(askUsageDataProvider);
    return Stack(
      fit: StackFit.expand,
      children: [
        TickerMode(
          enabled: !asking,
          child: ExcludeFocus(
            excluding: asking,
            child: ExcludeSemantics(excluding: asking, child: child),
          ),
        ),
        // Outside the navigator there is no overlay for the text field.
        if (asking) Overlay.wrap(child: const UsageDataPage()),
      ],
    );
  }
}

/// Asks whether usage data and crash reports may be sent. Both answers look
/// alike, and neither is chosen beforehand. A reader who agrees is asked for
/// their year of birth first: Google Play wants a neutral age screen in an app
/// open to children, so nothing here says which ages count.
class UsageDataPage extends ConsumerStatefulWidget {
  const UsageDataPage({this.onAnswered, super.key});

  final VoidCallback? onAnswered;

  @override
  ConsumerState<UsageDataPage> createState() => _UsageDataPageState();
}

class _UsageDataPageState extends ConsumerState<UsageDataPage> {
  final _year = TextEditingController();
  bool _askingYear = false;

  @override
  void dispose() {
    _year.dispose();
    super.dispose();
  }

  /// The year typed, in either digits, if someone could have been born in it.
  int? get _birthYear {
    final year = int.tryParse(Digits.toAscii(_year.text.trim()));
    final now = ref.read(clockProvider)().year;
    return year != null && year <= now && year > now - 120 ? year : null;
  }

  void _answered(Future<void> saved) {
    unawaited(saved);
    widget.onAnswered?.call();
  }

  void _submitYear() {
    if (_birthYear case final year?) {
      _answered(ref.read(usageDataProvider.notifier).agree(birthYear: year));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;

    Widget button(String label, VoidCallback? onPressed) => Expanded(
      child: FilledButton.tonal(
        onPressed: onPressed,
        child: Text(label, textAlign: TextAlign.center),
      ),
    );

    final texts = _askingYear
        ? [l10n.usageDataYearWhy]
        : [l10n.usageDataSent, l10n.usageDataNotSent, l10n.usageDataChoice];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.readingMaxWidth + 2 * AppSpacing.gutter,
            ),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.gutter),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (!_askingYear) ...[
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Icon(
                                Icons.insights_outlined,
                                size: 40,
                                color: SuhbaColors.of(context).accent,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                          ],
                          Semantics(
                            header: true,
                            child: Text(
                              _askingYear
                                  ? l10n.usageDataYearTitle
                                  : l10n.usageDataTitle,
                              style: textTheme.headlineSmall,
                              textScaler: AppTypography.displayScaler(context),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          for (final text in texts)
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.md,
                              ),
                              child: Text(text, style: textTheme.bodyLarge),
                            ),
                          if (_askingYear)
                            TextField(
                              controller: _year,
                              autofocus: true,
                              keyboardType: TextInputType.number,
                              textInputAction: TextInputAction.done,
                              maxLength: 4,
                              decoration: InputDecoration(
                                labelText: l10n.usageDataYearLabel,
                                counterText: '',
                              ),
                              onChanged: (_) => setState(() {}),
                              onSubmitted: (_) => _submitYear(),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.gutter),
                  child: Row(
                    children: [
                      if (_askingYear) ...[
                        button(
                          l10n.usageDataBack,
                          () => setState(() => _askingYear = false),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        button(
                          l10n.usageDataContinue,
                          _birthYear == null ? null : _submitYear,
                        ),
                      ] else ...[
                        button(
                          l10n.usageDataRefuse,
                          () => _answered(
                            ref.read(usageDataProvider.notifier).refuse(),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        button(
                          l10n.usageDataAgree,
                          () => setState(() => _askingYear = true),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
