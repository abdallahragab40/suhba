import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/format/digits.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';
import 'package:suhba/features/settings/presentation/feedback_tile.dart';

/// The player at the foot of the screen while something is being listened
/// to. Tapping it opens every control ([NarrationSheet]).
class NarrationBar extends ConsumerWidget {
  const NarrationBar({this.atScreenEdge = false, super.key});

  /// Whether nothing is below the bar, so it keeps clear of the system's
  /// own navigation.
  final bool atScreenEdge;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(
      narrationProvider.select(
        (s) => s == null ? null : (title: s.title, playing: s.playing),
      ),
    );
    if (now == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final controller = ref.read(narrationProvider.notifier);

    return Material(
      color: colors.surfaceAlt,
      child: SafeArea(
        top: false,
        bottom: atScreenEdge,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Divider(height: 1, color: colors.line),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      useRootNavigator: true,
                      builder: (_) => const NarrationSheet(),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutter,
                        vertical: AppSpacing.md,
                      ),
                      child: Text(
                        now.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: now.playing
                      ? l10n.narrationPause
                      : l10n.narrationResume,
                  icon: Icon(now.playing ? Icons.pause : Icons.play_arrow),
                  onPressed: controller.toggle,
                ),
                IconButton(
                  tooltip: l10n.narrationClose,
                  icon: const Icon(Icons.close),
                  onPressed: controller.close,
                ),
                const SizedBox(width: AppSpacing.xs),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Every control: place, lines, speed. Closes with the track.
class NarrationSheet extends ConsumerWidget {
  const NarrationSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(narrationProvider.select((s) => s == null), (_, closed) {
      if (closed) unawaited(Navigator.of(context).maybePop());
    });
    final now = ref.watch(narrationProvider);
    if (now == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = SuhbaColors.of(context);
    final format = DisplayFormatter.of(context);
    final controller = ref.read(narrationProvider.notifier);
    final length = now.track.duration;
    final position = now.position > length ? length : now.position;
    final small = Theme.of(
      context,
    ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceDim);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.gutter),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            now.title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          // Playback runs left to right in every language, as on tape.
          Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              children: [
                Slider(
                  value: position.inMilliseconds.toDouble(),
                  max: length.inMilliseconds.toDouble(),
                  label: l10n.narrationPosition,
                  semanticFormatterCallback: (ms) => narrationTime(
                    context,
                    Duration(milliseconds: ms.round()),
                  ),
                  onChanged: (ms) =>
                      controller.seek(Duration(milliseconds: ms.round())),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(narrationTime(context, position), style: small),
                      Text(narrationTime(context, length), style: small),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      tooltip: l10n.narrationPrevious,
                      icon: const Icon(Icons.skip_previous),
                      onPressed: () => controller.skip(-1),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    IconButton.filled(
                      tooltip: now.playing
                          ? l10n.narrationPause
                          : l10n.narrationResume,
                      iconSize: 32,
                      icon: Icon(now.playing ? Icons.pause : Icons.play_arrow),
                      onPressed: controller.toggle,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    IconButton(
                      tooltip: l10n.narrationNext,
                      icon: const Icon(Icons.skip_next),
                      onPressed: () => controller.skip(1),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(l10n.narrationSpeed, style: small),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.xs,
            alignment: WrapAlignment.center,
            children: [
              for (final speed in NarrationController.speeds)
                ChoiceChip(
                  label: Text(
                    format.digits(
                      speed == speed.roundToDouble()
                          ? '${speed.round()}×'
                          : format.digitStyle == DigitStyle.arabicIndic
                          ? '${'$speed'.replaceAll('.', '٫')}×'
                          : '$speed×',
                    ),
                  ),
                  selected: now.speed == speed,
                  onSelected: (_) => controller.setSpeed(speed),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.narrationVoiceNote,
            textAlign: TextAlign.center,
            style: small,
          ),
          TextButton.icon(
            icon: const Icon(Icons.flag_outlined),
            label: Text(l10n.narrationReport),
            onPressed: () {
              final time = narrationTime(context, position);
              // This sheet closes with the track, and would take a message
              // being written above it along.
              final navigator = Navigator.of(context)..pop();
              if (now.playing) controller.toggle();
              unawaited(
                showFeedbackSheet(
                  navigator.context,
                  passage: (
                    origin: now.title,
                    text: l10n.narrationReportPlace(time),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
