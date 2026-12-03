import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/core/design_system/tokens/radii.dart';
import 'package:suhba/core/design_system/tokens/spacing.dart';
import 'package:suhba/core/l10n/generated/app_localizations.dart';
import 'package:suhba/features/films/presentation/film.dart';
import 'package:suhba/features/narration/domain/narration.dart';
import 'package:suhba/features/narration/presentation/narration_button.dart';
import 'package:suhba/features/narration/presentation/narration_controller.dart';

/// Plays a recording: as its film if it has one, else with the listen button.
class WatchOrListen extends ConsumerWidget {
  const WatchOrListen({
    required this.trackId,
    required this.title,
    required this.subtitle,
    required this.lines,
    super.key,
  });

  final String trackId;
  final String title;
  final String subtitle;

  /// The text of each line, by [NarrationPart.unit]: the film's captions.
  final Map<String, String> lines;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final track = ref.watch(narrationIndexProvider).value?[trackId];
    final film = films[trackId];
    return track == null || film == null
        ? NarrationButton(trackId: trackId, title: title, subtitle: subtitle)
        : _FilmView(this, track, film);
  }
}

/// The film on its page. The sound, the place and the speed are the player's.
class _FilmView extends StatelessWidget {
  const _FilmView(this.of, this.track, this.film);
  final WatchOrListen of;
  final NarrationTrack track;
  final Film film;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.sm),
    child: ClipRRect(
      borderRadius: const BorderRadius.all(AppRadii.md),
      child: Stack(
        children: [
          _FilmScreen(view: this, keepsAwake: true),
          PositionedDirectional(
            end: 0,
            bottom: 0,
            child: _FilmButton(
              icon: Icons.fullscreen,
              label: AppLocalizations.of(context).filmFullScreen,
              onPressed: () => Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute<void>(
                  fullscreenDialog: true,
                  builder: (_) => _FilmPage(view: this),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// The film alone, with its captions. On an upright screen it lies sideways,
/// so it fills the phone even when its rotation is locked.
class _FilmPage extends ConsumerStatefulWidget {
  const _FilmPage({required this.view});
  final _FilmView view;

  @override
  ConsumerState<_FilmPage> createState() => _FilmPageState();
}

class _FilmPageState extends ConsumerState<_FilmPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
    );
  }

  @override
  void dispose() {
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
    super.dispose();
  }

  String? _caption(NarrationState? now) {
    final track = widget.view.track;
    if (now?.track.id != track.id) return null;
    final at = track.partAt(now!.position);
    final text = widget.view.of.lines[track.parts[at].unit];
    if (text == null) return null;
    final from = track.parts[at].start;
    final to = at + 1 < track.parts.length
        ? track.parts[at + 1].start
        : track.duration;
    final share =
        (now.position - from).inMilliseconds / (to - from).inMilliseconds;
    final pieces = captionsOf(text);
    return pieces
        .firstWhere((p) => share < p.to, orElse: () => pieces.last)
        .text;
  }

  @override
  Widget build(BuildContext context) {
    final caption = ref.watch(narrationProvider.select(_caption));
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: RotatedBox(
          quarterTurns:
              MediaQuery.orientationOf(context) == Orientation.portrait ? 1 : 0,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Center(child: _FilmScreen(view: widget.view)),
              if (caption != null)
                Align(
                  alignment: Alignment.bottomCenter,
                  child: IgnorePointer(child: _Caption(caption)),
                ),
              Align(
                alignment: AlignmentDirectional.topStart,
                child: _FilmButton(
                  icon: Icons.close,
                  label: AppLocalizations.of(context).filmClose,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Caption extends StatelessWidget {
  const _Caption(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(AppSpacing.md),
    child: DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0xD90F221C),
        borderRadius: BorderRadius.all(AppRadii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: Colors.white),
        ),
      ),
    ),
  );
}

class _FilmButton extends StatelessWidget {
  const _FilmButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: label,
    onPressed: onPressed,
    icon: DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0x990F221C),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxs),
        child: Icon(icon, color: Colors.white),
      ),
    ),
  );
}

/// The moving picture; a tap plays and pauses.
class _FilmScreen extends ConsumerStatefulWidget {
  const _FilmScreen({required this.view, this.keepsAwake = false});
  final _FilmView view;

  /// The film on the page does this; it outlives the full screen.
  final bool keepsAwake;

  @override
  ConsumerState<_FilmScreen> createState() => _FilmScreenState();
}

class _FilmScreenState extends ConsumerState<_FilmScreen>
    with SingleTickerProviderStateMixin {
  static const _screen = MethodChannel('suhba/screen');

  late final _ticker = createTicker(_tick);
  late final _shots = widget.view.film.shots(widget.view.track);
  final _time = ValueNotifier<double>(0);

  /// The player's last word, and how long ago it was: the picture moves
  /// smoothly between them.
  NarrationState? _now;
  Duration _elapsed = Duration.zero;
  Duration _heardAt = Duration.zero;

  @override
  void initState() {
    super.initState();
    ref.listenManual(
      narrationProvider,
      (_, now) => _hear(now),
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    _keepScreenOn(false);
    _ticker.dispose();
    _time.dispose();
    super.dispose();
  }

  void _hear(NarrationState? now) {
    final was = _now;
    _now = now?.track.id == widget.view.track.id ? now : null;
    _heardAt = _elapsed;
    _show();
    final playing = _now?.playing ?? false;
    if (playing != _ticker.isActive) {
      _elapsed = _heardAt = Duration.zero;
      playing ? unawaited(_ticker.start()) : _ticker.stop();
      _keepScreenOn(playing);
    }
    if (was?.playing != _now?.playing && mounted) setState(() {});
  }

  void _tick(Duration elapsed) {
    _elapsed = elapsed;
    _show();
  }

  void _show() {
    final now = _now;
    if (now == null) return;
    final since = now.playing ? _elapsed - _heardAt : Duration.zero;
    _time.value =
        (now.position.inMicroseconds + since.inMicroseconds * now.speed) / 1e6;
  }

  /// A film is watched without touching the screen.
  void _keepScreenOn(bool on) {
    if (!widget.keepsAwake) return;
    unawaited(
      _screen
          .invokeMethod<void>('keepOn', on)
          .catchError((_) {}, test: (e) => e is MissingPluginException),
    );
  }

  Future<void> _tap() async {
    final controller = ref.read(narrationProvider.notifier);
    if (_now != null) return controller.toggle();
    final messenger = ScaffoldMessenger.of(context);
    final failed = AppLocalizations.of(context).narrationFailed;
    final started = await controller.start(
      widget.view.track,
      title: widget.view.of.title,
      subtitle: widget.view.of.subtitle,
    );
    if (!started) messenger.showSnackBar(SnackBar(content: Text(failed)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final playing = _now?.playing;
    return Semantics(
      button: true,
      label: switch (playing) {
        null => l10n.filmWatch,
        true => l10n.narrationPause,
        false => l10n.narrationResume,
      },
      child: GestureDetector(
        onTap: () => unawaited(_tap()),
        child: AspectRatio(
          aspectRatio: filmSize.aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              RepaintBoundary(
                child: CustomPaint(
                  painter: _FilmPainter(
                    _time,
                    shots: playing == null
                        ? [Shot(-2, widget.view.film.opening)]
                        : _shots,
                    length: widget.view.track.duration.inMilliseconds / 1000,
                    opening: playing == null,
                    still: MediaQuery.disableAnimationsOf(context),
                  ),
                ),
              ),
              if (playing != true)
                // Below the faces.
                const Align(
                  alignment: Alignment(0, 0.6),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xCC0F221C),
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.sm),
                      child: Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 44,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilmPainter extends CustomPainter {
  _FilmPainter(
    this.time, {
    required this.shots,
    required this.length,
    required this.opening,
    required this.still,
  }) : super(repaint: time);

  final ValueListenable<double> time;
  final List<Shot> shots;
  final double length;
  final bool opening;
  final bool still;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..clipRect(Offset.zero & size)
      ..scale(size.width / filmSize.width);
    paintFilm(
      canvas,
      opening ? 0 : time.value.clamp(0, length - 0.01),
      shots: shots,
      length: length,
      still: still,
    );
  }

  @override
  bool shouldRepaint(_FilmPainter old) =>
      old.shots != shots || old.still != still;
}
