import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/analytics/analytics_service.dart';
import 'package:suhba/core/design_system/tokens/motion.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/design_system/tokens/suhba_colors.dart';
import 'package:suhba/core/format/digits.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';

/// `4:05`, in the reader's digits.
String narrationTime(BuildContext context, Duration time) =>
    DisplayFormatter.of(
      context,
    ).digits('${time.inMinutes}:${'${time.inSeconds % 60}'.padLeft(2, '0')}');

/// `1.25×`, in the reader's digits.
String narrationSpeedLabel(BuildContext context, double speed) {
  final format = DisplayFormatter.of(context);
  return format.digits(
    speed == speed.roundToDouble()
        ? '${speed.round()}×'
        : format.digitStyle == DigitStyle.arabicIndic
        ? '${'$speed'.replaceAll('.', '٫')}×'
        : '$speed×',
  );
}

/// Plays [track], and says so if it cannot be played. [event] is what it
/// counts as: listening, or a film.
Future<void> startNarration(
  BuildContext context,
  WidgetRef ref,
  NarrationTrack track, {
  required String title,
  required String subtitle,
  String event = AnalyticsEvents.narrationStarted,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final analytics = ref.read(analyticsProvider);
  final failed = AppLocalizations.of(context).narrationFailed;
  final started = await ref
      .read(narrationProvider.notifier)
      .start(track, title: title, subtitle: subtitle);
  if (!started) {
    messenger.showSnackBar(SnackBar(content: Text(failed)));
    return;
  }
  analytics.event(event, {
    AnalyticsParams.contentType: track.id.split('/').first,
    AnalyticsParams.contentId: track.id,
  });
}

/// "Listen" beside a text that has a recording; nothing when it has none.
class NarrationButton extends ConsumerWidget {
  const NarrationButton({
    required this.trackId,
    required this.title,
    required this.subtitle,
    this.compact = false,
    super.key,
  });

  final String trackId;

  /// One word, to stand in a row with other buttons.
  final bool compact;

  /// What the player and the lock screen call the track.
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final track = ref.watch(narrationIndexProvider).value?[trackId];
    if (track == null) return const SizedBox.shrink();
    // Null: another track, or none, is open.
    final playing = ref.watch(
      narrationProvider.select(
        (now) => now?.track.id == trackId ? now!.playing : null,
      ),
    );
    final controller = ref.read(narrationProvider.notifier);

    final label = switch (playing) {
      null =>
        '${l10n.narrationListen} (${narrationTime(context, track.duration)})',
      true => l10n.narrationPause,
      false => l10n.narrationResume,
    };
    final button = OutlinedButton.icon(
      onPressed: playing == null
          ? () => unawaited(
              startNarration(
                context,
                ref,
                track,
                title: title,
                subtitle: subtitle,
              ),
            )
          : controller.toggle,
      icon: Icon(playing ?? false ? Icons.pause : Icons.headphones_outlined),
      label: compact
          ? Text(l10n.narrationListen, semanticsLabel: label)
          : Text(label),
    );
    return compact
        ? button
        : Align(alignment: AlignmentDirectional.centerStart, child: button);
  }
}

/// Marks the text being read aloud, and keeps it on screen while the reader
/// follows along. [group] and [index] name the text, as in
/// [NarrationPart.reads].
class NarrationHighlight extends ConsumerWidget {
  const NarrationHighlight({
    required this.trackId,
    required this.group,
    required this.index,
    required this.child,
    this.underFilm = false,
    super.key,
  });

  final String trackId;
  final String group;
  final int index;
  final Widget child;

  /// Whether a film stands above the text. The page then scrolls along only
  /// for a reader who has gone past it.
  final bool underFilm;

  /// Brings the line into view if it is just below what is on screen. A
  /// reader who has moved elsewhere in the text is left there.
  void _follow(BuildContext context) {
    final box = context.findRenderObject();
    final scroll = Scrollable.maybeOf(context);
    final view = scroll?.context.findRenderObject();
    if (box is! RenderBox || view is! RenderBox || !box.hasSize) return;
    if (scroll!.position.isScrollingNotifier.value) return;
    final top = box.localToGlobal(Offset.zero, ancestor: view).dy;
    final height = view.size.height;
    if (underFilm && scroll.position.pixels < height * 0.75) return;
    final hidden = top + box.size.height > height;
    if (!hidden || top < 0 || top > height * 1.25) return;
    unawaited(
      Scrollable.ensureVisible(
        context,
        alignment: 0.1,
        duration: AppMotion.resolve(context, AppMotion.long),
        curve: AppMotion.easeStandard,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reading = narrationProvider.select(
      (now) => now?.track.id == trackId && now!.part.reads(group, index),
    );
    ref.listen(reading, (_, now) {
      if (now) _follow(context);
    });
    final color = SuhbaColors.of(context).verseSurface;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Painted behind the text and a little around it: nothing moves.
        PositionedDirectional(
          start: -AppSpacing.xs,
          end: -AppSpacing.xs,
          top: -AppSpacing.xxs,
          bottom: -AppSpacing.xxs,
          child: AnimatedContainer(
            duration: AppMotion.resolve(context, AppMotion.medium),
            decoration: BoxDecoration(
              color: ref.watch(reading) ? color : color.withValues(alpha: 0),
              borderRadius: const BorderRadius.all(AppRadii.sm),
            ),
          ),
        ),
        SizedBox(width: double.infinity, child: child),
      ],
    );
  }
}
