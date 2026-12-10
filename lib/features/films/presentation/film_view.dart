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

/// The still picture that stands for a film in a list.
class FilmCover extends StatelessWidget {
  const FilmCover(this.trackId, {super.key});
  final String trackId;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: const BorderRadius.all(AppRadii.sm),
    child: CustomPaint(painter: _CoverPainter(films[trackId]?.cover)),
  );
}

class _CoverPainter extends CustomPainter {
  const _CoverPainter(this.scene);
  final Scene? scene;

  /// Fills [size] from the middle of the scene, once it has all come in.
  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.height / filmSize.height)
      ..translate(-filmSize.width / 2, -filmSize.height / 2);
    scene?.call(canvas, const Moment(9, 10));
  }

  @override
  bool shouldRepaint(_CoverPainter old) => old.scene != scene;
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
          _FilmScreen(view: this),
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
class _FilmPage extends StatefulWidget {
  const _FilmPage({required this.view});
  final _FilmView view;

  @override
  State<_FilmPage> createState() => _FilmPageState();
}

class _FilmPageState extends State<_FilmPage> {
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

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    body: SafeArea(
      child: RotatedBox(
        quarterTurns: MediaQuery.orientationOf(context) == Orientation.portrait
            ? 1
            : 0,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(child: _FilmScreen(view: widget.view, full: true)),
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

class _Caption extends StatelessWidget {
  const _Caption(this.text, {required this.full});
  final String text;
  final bool full;

  /// All of it shows: with large text on a small film it is made smaller to
  /// fit above the controls.
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, room) => FittedBox(
      fit: BoxFit.scaleDown,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: room.maxWidth),
        child: _box(context),
      ),
    ),
  );

  Widget _box(BuildContext context) => Padding(
    padding: EdgeInsets.all(full ? AppSpacing.md : AppSpacing.xs),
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
          style:
              (full
                      ? Theme.of(context).textTheme.titleMedium
                      : Theme.of(context).textTheme.bodySmall)
                  ?.copyWith(color: Colors.white),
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
    this.selectedIcon,
    this.selected,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  /// For a button that turns something on and off.
  final IconData? selectedIcon;
  final bool? selected;

  static Widget _round(IconData icon) => DecoratedBox(
    decoration: const BoxDecoration(
      color: Color(0x990F221C),
      shape: BoxShape.circle,
    ),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xxs),
      child: Icon(icon, color: Colors.white),
    ),
  );

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: label,
    onPressed: onPressed,
    isSelected: selected,
    icon: _round(icon),
    selectedIcon: switch (selectedIcon) {
      final on? => _round(on),
      null => null,
    },
  );
}

/// The moving picture; a tap plays and pauses.
class _FilmScreen extends ConsumerStatefulWidget {
  const _FilmScreen({required this.view, this.full = false});
  final _FilmView view;

  /// Whether it has the whole screen.
  final bool full;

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

  bool _captions = true;

  /// The controls leave a moving film alone.
  bool _controls = true;
  Timer? _hiding;

  void _showControls() {
    _hiding?.cancel();
    if (!_controls) setState(() => _controls = true);
    if (_now?.playing ?? false) {
      _hiding = Timer(
        const Duration(seconds: 3),
        () => setState(() => _controls = false),
      );
    }
  }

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
    _hiding?.cancel();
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
    if (was?.playing != _now?.playing && mounted) {
      setState(_showControls);
    }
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
    // The film on the page does this; it outlives the full screen.
    if (widget.full) return;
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

  String? _caption(NarrationState? now) {
    final track = widget.view.track;
    if (!_captions || now?.track.id != track.id) return null;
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
    final l10n = AppLocalizations.of(context);
    final playing = _now?.playing;
    final caption = ref.watch(narrationProvider.select(_caption));
    return AspectRatio(
      aspectRatio: filmSize.aspectRatio,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Semantics(
            container: true,
            button: true,
            label: switch (playing) {
              null => l10n.filmWatch,
              true => l10n.narrationPause,
              false => l10n.narrationResume,
            },
            child: GestureDetector(
              onTap: () => unawaited(_tap()),
              child: RepaintBoundary(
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
            ),
          ),
          if (playing != true)
            IgnorePointer(
              child: Align(
                // Below the faces; then above the captions and controls.
                alignment: Alignment(0, playing == null ? 0.6 : -0.2),
                child: const DecoratedBox(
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
            ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (caption != null)
                Flexible(
                  child: IgnorePointer(
                    child: _Caption(caption, full: widget.full),
                  ),
                ),
              if (playing == null)
                _Length(widget.view.track.duration)
              else if (_controls || MediaQuery.accessibleNavigationOf(context))
                _Controls(
                  time: _time,
                  length: widget.view.track.duration,
                  captions: widget.full ? _captions : null,
                  onCaptions: () => setState(() => _captions = !_captions),
                  onTouched: _showControls,
                ),
            ],
          ),
          // On the page the row below has no room for it.
          if (!widget.full &&
              playing != null &&
              (_controls || MediaQuery.accessibleNavigationOf(context)))
            PositionedDirectional(
              top: 0,
              end: 0,
              child: _FilmButton(
                icon: Icons.closed_caption_off,
                selectedIcon: Icons.closed_caption,
                selected: _captions,
                label: l10n.filmCaptions,
                onPressed: () {
                  _showControls();
                  setState(() => _captions = !_captions);
                },
              ),
            ),
        ],
      ),
    );
  }
}

/// How long the film is, before it starts.
class _Length extends StatelessWidget {
  const _Length(this.length);
  final Duration length;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            color: Color(0xCC0F221C),
            borderRadius: BorderRadius.all(AppRadii.sm),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            child: Text(
              narrationTime(context, length),
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(color: Colors.white),
            ),
          ),
        ),
      ),
    ),
  );
}

/// The place in the film, its speed and its captions.
class _Controls extends ConsumerWidget {
  const _Controls({
    required this.time,
    required this.length,
    required this.captions,
    required this.onCaptions,
    required this.onTouched,
  });

  /// Seconds.
  final ValueListenable<double> time;
  final Duration length;

  /// Whether they are on; null where their button is elsewhere.
  final bool? captions;
  final VoidCallback onCaptions;
  final VoidCallback onTouched;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(narrationProvider.notifier);
    final speed = ref.watch(narrationProvider.select((now) => now?.speed ?? 1));
    final style = Theme.of(
      context,
    ).textTheme.labelMedium?.copyWith(color: Colors.white);
    const speeds = NarrationController.speeds;
    return ColoredBox(
      color: const Color(0xCC0F221C),
      child: Row(
        children: [
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: time,
              builder: (context, seconds, _) {
                final max = length.inMilliseconds / 1000;
                final at = seconds.clamp(0.0, max);
                String text(double s) =>
                    narrationTime(context, Duration(seconds: s.floor()));
                return Row(
                  children: [
                    const SizedBox(width: AppSpacing.sm),
                    // Made smaller, with large text, rather than pushed
                    // past the edge.
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '${text(at)} / ${narrationTime(context, length)}',
                          textDirection: TextDirection.ltr,
                          style: style,
                        ),
                      ),
                    ),
                    Expanded(
                      // As in the player: left to right in every language.
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Slider(
                          value: at,
                          max: max,
                          activeColor: Colors.white,
                          inactiveColor: Colors.white38,
                          label: l10n.narrationPosition,
                          semanticFormatterCallback: text,
                          onChanged: (s) {
                            onTouched();
                            controller.seek(
                              Duration(milliseconds: (s * 1000).round()),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (captions case final on?)
            IconButton(
              tooltip: l10n.filmCaptions,
              isSelected: on,
              color: Colors.white,
              icon: const Icon(Icons.closed_caption_off, color: Colors.white),
              selectedIcon: const Icon(
                Icons.closed_caption,
                color: Colors.white,
              ),
              onPressed: () {
                onTouched();
                onCaptions();
              },
            ),
          Tooltip(
            message: l10n.narrationSpeed,
            child: TextButton(
              onPressed: () {
                onTouched();
                controller.setSpeed(
                  speeds[(speeds.indexOf(speed) + 1) % speeds.length],
                );
              },
              child: Text(narrationSpeedLabel(context, speed), style: style),
            ),
          ),
          // The page's full screen button.
          if (captions == null) const SizedBox(width: 48),
        ],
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
