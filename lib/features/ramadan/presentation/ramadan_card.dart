import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:suhba/core/design_system/tokens/palette.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/format/display_formatter.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/ramadan/domain/ramadan_season.dart';
import 'package:suhba/features/reminders/data/flutter_reminder_service.dart';
import 'package:suhba/features/reminders/domain/reading_reminder.dart';
import 'package:suhba/features/reminders/presentation/reminder_providers.dart';

/// The Hijri year whose Ramadan card the reader hid; it comes back the
/// next year.
final ramadanHiddenProvider = NotifierProvider<RamadanHidden, int?>(
  RamadanHidden.new,
);

class RamadanHidden extends Notifier<int?> {
  @override
  int? build() => int.tryParse(
    ref.read(settingsStoreProvider).getString(SettingsKeys.ramadanHidden) ?? '',
  );

  void hide(int year) {
    state = year;
    unawaited(
      ref
          .read(settingsStoreProvider)
          .setString(SettingsKeys.ramadanHidden, '$year'),
    );
  }
}

/// The card at the top of Home from a week before Ramadan to the third day
/// of Eid: a night sky with lanterns, the day, a line from the Seerah with
/// a way to its passage, the month's days, and the season's notifications.
class RamadanCard extends ConsumerWidget {
  const RamadanCard({
    required this.season,
    this.source,
    this.onMonthStories,
    super.key,
  });

  final RamadanSeason season;

  /// The route of the passage its words come from (chosen in content, by
  /// phase); null before Ramadan, when it quotes nothing.
  final String? source;

  /// Moves to this month's events on Home; null when the month has none.
  final VoidCallback? onMonthStories;

  static const _gold = Palette.goldOnNight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final format = DisplayFormatter.of(context);
    final text = Theme.of(context).textTheme;
    final date = season.date;
    final phase = season.phase;
    final (kicker, title, body) = switch (phase) {
      RamadanPhase.approaching => (
        l10n.ramadanDaysToGo(season.daysToGo, format.integer(season.daysToGo)),
        l10n.ramadanApproachingTitle,
        l10n.ramadanApproachingBody,
      ),
      RamadanPhase.ramadan => (
        l10n.ramadanDay(format.integer(date.day), format.integer(date.year)),
        l10n.ramadanTitle,
        l10n.ramadanBody,
      ),
      RamadanPhase.lastTen => (
        l10n.ramadanDay(format.integer(date.day), format.integer(date.year)),
        l10n.ramadanLastTenTitle,
        l10n.ramadanLastTenBody,
      ),
      RamadanPhase.eid => (
        l10n.eidDay(format.integer(date.day), format.integer(date.year)),
        l10n.eidTitle,
        l10n.eidBody,
      ),
    };
    final source = phase == RamadanPhase.approaching ? null : this.source;
    final reminder = ref.watch(reminderProvider).value;
    final canNotify =
        remindersOnThisPlatform &&
        phase != RamadanPhase.eid &&
        reminder != null &&
        reminder.supported &&
        !reminder.seasons;
    final light = TextButton.styleFrom(foregroundColor: Palette.textOnNight);

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(AppRadii.lg),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0B1A16), Palette.deepGreen],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExcludeSemantics(
                child: SizedBox(
                  height: 128,
                  child: CustomPaint(
                    painter: _NightPainter(
                      lanterns: phase != RamadanPhase.approaching,
                      rtl: Directionality.of(context) == TextDirection.rtl,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      kicker,
                      style: text.labelLarge?.copyWith(color: _gold),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        style: text.headlineSmall?.copyWith(
                          color: Palette.textOnNight,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      body,
                      style: text.bodyMedium?.copyWith(
                        color: Palette.dimOnDeepGreen,
                      ),
                    ),
                    if (source != null)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          style: TextButton.styleFrom(
                            foregroundColor: _gold,
                            padding: EdgeInsets.zero,
                          ),
                          onPressed: () => context.push(source),
                          icon: const Icon(Icons.menu_book_outlined, size: 18),
                          label: Text(l10n.ramadanReadSource),
                        ),
                      ),
                    if (phase == RamadanPhase.ramadan ||
                        phase == RamadanPhase.lastTen) ...[
                      const SizedBox(height: AppSpacing.xs),
                      _Days(day: date.day),
                    ],
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xxs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (onMonthStories case final go?)
                          FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: _gold,
                              foregroundColor: Palette.deepGreenLowest,
                            ),
                            onPressed: go,
                            icon: const Icon(Icons.auto_stories_outlined),
                            label: Text(l10n.ramadanMonthStories),
                          ),
                        if (canNotify)
                          TextButton.icon(
                            style: light,
                            onPressed: () => unawaited(_notify(context, ref)),
                            icon: const Icon(
                              Icons.notifications_active_outlined,
                            ),
                            label: Text(l10n.ramadanNotifyMe(phase.name)),
                          ),
                        TextButton(
                          style: light,
                          onPressed: () => ref
                              .read(ramadanHiddenProvider.notifier)
                              .hide(season.year),
                          child: Text(l10n.ramadanHide),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _notify(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    await ref.read(reminderProvider.notifier).setSeasons(true);
    final now = ref.read(reminderProvider).value;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          now != null && now.seasons
              ? l10n.ramadanNotifyOn
              : now?.issue == ReminderIssue.denied
              ? l10n.reminderDenied
              : l10n.reminderFailed,
        ),
      ),
    );
  }
}

/// Thirty days, from the start of the reading: those gone filled, today
/// ringed, the last ten a shade lighter.
class _Days extends StatelessWidget {
  const _Days({required this.day});
  final int day;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Row(
      children: [
        for (var d = 1; d <= 30; d++)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: AspectRatio(
                aspectRatio: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: d < day
                        ? Palette.goldOnNight
                        : d == day
                        ? Palette.goldOnNight.withValues(alpha: 0.35)
                        : d >= 21
                        ? const Color(0xFF2E5245)
                        : Palette.deepGreenHighest,
                    border: d == day
                        ? Border.all(color: Palette.goldOnNight, width: 1.5)
                        : null,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Stars, a crescent on the side the reading starts from, lanterns on the
/// other, and a far-off line of arches with a dome and a minaret.
class _NightPainter extends CustomPainter {
  _NightPainter({required this.lanterns, required this.rtl});

  final bool lanterns;
  final bool rtl;

  static const _gold = Palette.goldOnNight;

  @override
  void paint(Canvas canvas, Size size) {
    if (!rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    final rnd = math.Random(7);
    final star = Paint()..color = const Color(0xCCFFF6DC);
    for (var i = 0; i < 38; i++) {
      canvas.drawCircle(
        Offset(
          rnd.nextDouble() * size.width,
          rnd.nextDouble() * size.height * 0.9,
        ),
        rnd.nextDouble() * 1.3 + 0.3,
        star,
      );
    }
    final c = Offset(size.width - 64, 58);
    final crescent = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: 30)),
      Path()..addOval(
        Rect.fromCircle(center: c + const Offset(-13, -8), radius: 27),
      ),
    );
    canvas
      ..drawCircle(
        c,
        46,
        Paint()
          ..shader = RadialGradient(
            colors: [_gold.withValues(alpha: 0.25), _gold.withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: c, radius: 46)),
      )
      ..drawPath(crescent, Paint()..color = _gold);

    if (lanterns) {
      for (final (x, drop, scale) in const [
        (38.0, 30.0, 0.85),
        (84.0, 56.0, 1.1),
        (130.0, 26.0, 0.75),
      ]) {
        _lantern(canvas, Offset(x, drop), scale);
      }
    }

    final base = size.height - 14;
    final ground = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, base);
    for (var x = 0.0; x < size.width; x += 28) {
      ground
        ..lineTo(x + 4, base)
        ..quadraticBezierTo(x + 14, base - 16, x + 24, base);
    }
    final mid = size.width * 0.52;
    ground
      ..lineTo(size.width, base)
      ..lineTo(size.width, size.height)
      ..close()
      ..addOval(
        Rect.fromCircle(center: Offset(mid, size.height - 22), radius: 16),
      )
      ..addRect(Rect.fromLTWH(mid + 34, size.height - 56, 7, 44))
      ..addOval(
        Rect.fromCircle(
          center: Offset(mid + 37.5, size.height - 58),
          radius: 5,
        ),
      );
    canvas.drawPath(ground, Paint()..color = const Color(0x8C1E4035));
  }

  void _lantern(Canvas canvas, Offset at, double s) {
    canvas
      ..drawLine(
        Offset(at.dx, 0),
        at,
        Paint()
          ..color = _gold.withValues(alpha: 0.7)
          ..strokeWidth = 1,
      )
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(s)
      ..drawCircle(
        const Offset(0, 22),
        30,
        Paint()
          ..shader =
              RadialGradient(
                colors: [
                  const Color(0xFFFFC765).withValues(alpha: 0.35),
                  const Color(0x00FFC765),
                ],
              ).createShader(
                Rect.fromCircle(center: const Offset(0, 22), radius: 30),
              ),
      );
    final frame = Paint()..color = _gold;
    final rib = Paint()
      ..color = const Color(0xAA8A6420)
      ..strokeWidth = 1;
    final body = Path()
      ..moveTo(-8, 8)
      ..lineTo(8, 8)
      ..lineTo(12, 18)
      ..lineTo(10, 36)
      ..lineTo(-10, 36)
      ..lineTo(-12, 18)
      ..close();
    canvas
      ..drawCircle(Offset.zero, 3, frame)
      ..drawPath(
        Path()
          ..moveTo(-8, 8)
          ..lineTo(0, 2)
          ..lineTo(8, 8)
          ..close(),
        frame,
      )
      ..drawPath(
        body,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE2A0), Color(0xFFE8A83E)],
          ).createShader(const Rect.fromLTRB(-12, 8, 12, 36)),
      )
      ..drawPath(
        body,
        Paint()
          ..color = _gold
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6,
      )
      ..drawLine(const Offset(0, 8), const Offset(0, 36), rib)
      ..drawLine(const Offset(-12, 18), const Offset(12, 18), rib)
      ..drawRect(const Rect.fromLTRB(-9, 36, 9, 40), frame)
      ..drawPath(
        Path()
          ..moveTo(-5, 40)
          ..lineTo(5, 40)
          ..lineTo(0, 47)
          ..close(),
        frame,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_NightPainter old) =>
      old.lanterns != lanterns || old.rtl != rtl;
}
