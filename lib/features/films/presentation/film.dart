import 'dart:math';

import 'package:flutter/material.dart';
import 'package:suhba/core/design_system/tokens/fonts.dart';
import 'package:suhba/features/narration/domain/narration.dart';

part 'catalogue.dart';
part 'more_scenes.dart';
part 'app_films.dart';
part 'people.dart';
part 'prophet_films.dart';
part 'prophet_scenes.dart';
part 'scenes.dart';
part 'seerah_films.dart';
part 'seerah_scenes.dart';
part 'story_scenes.dart';
part 'summary_scenes.dart';
part 'things.dart';

/// An animated film of a recorded track, drawn in code: a picture for each
/// line of the reading, so it needs no video file.
///
/// The Prophet ﷺ and the Companions are never drawn: places, things, light
/// and footprints stand for them. The grandfather and the two children are
/// invented, and live today. Nobody may take them for the people of the story,
/// so the grandfather is off the screen while the story is told.
@immutable
class Film {
  const Film({required this.opening, required this.scenes, this.cover});

  /// Shown before the film starts.
  final Scene opening;

  /// By the line it starts with ([NarrationPart.unit]); a line without its
  /// own keeps the one before.
  final Map<String, Scene> scenes;

  /// The picture that stands for the film in a list.
  final Scene? cover;

  /// The pictures of [track], in order.
  List<Shot> shots(NarrationTrack track) => [
    for (final part in track.parts)
      if (scenes[part.unit] case final scene?)
        Shot(part.start.inMilliseconds / 1000, scene),
  ];
}

const filmSize = Size(1280, 720);

typedef Scene = void Function(Canvas c, Moment m);

/// One moment of a scene.
class Moment {
  const Moment(this.t, this.length);

  /// Seconds since the scene began, and how long it lasts.
  final double t;
  final double length;

  /// 0 before [from], 1 after [to], smooth between them.
  double ease(double from, double to) =>
      Curves.easeInOut.transform(((t - from) / (to - from)).clamp(0.0, 1.0));

  /// [ease] over shares of the scene, whatever its length.
  double share(double from, double to) => ease(from * length, to * length);
}

class Shot {
  const Shot(this.start, this.scene);
  final double start;
  final Scene scene;
}

/// Draws the film at [t] seconds on a canvas of [filmSize]. Each picture
/// fades in over the last and is pushed in slowly; a [still] film shows each
/// one finished and unmoving.
void paintFilm(
  Canvas c,
  double t, {
  required List<Shot> shots,
  required double length,
  bool still = false,
}) {
  const fade = 0.7;
  for (var i = 0; i < shots.length; i++) {
    final start = shots[i].start;
    final end = i + 1 < shots.length ? shots[i + 1].start : length;
    if (t < start || t >= end + (still ? 0 : fade)) continue;
    final moment = Moment(still ? end - start : t - start, end - start);
    final alpha = i == 0 || still ? 1.0 : ((t - start) / fade).clamp(0.0, 1.0);
    final zoom = still ? 1.0 : 1 + 0.045 * (moment.t / moment.length);
    if (alpha < 1) {
      c.saveLayer(
        Offset.zero & filmSize,
        Paint()..color = Colors.white.withValues(alpha: alpha),
      );
    } else {
      c.save();
    }
    c
      ..translate(640, 360)
      ..scale(zoom)
      ..translate(-640, -360);
    shots[i].scene(c, moment);
    c.restore();
  }
}

/// [text] in pieces short enough to read at once, each with the share of the
/// line's time it takes.
List<({double from, double to, String text})> captionsOf(String text) {
  final pieces = <String>[];
  for (final part in text.split(RegExp(r'(?<=[،.؟!:])\s+'))) {
    if (pieces.isNotEmpty && pieces.last.length + part.length < 62) {
      pieces.last += ' $part';
    } else {
      pieces.add(part);
    }
  }
  final total = pieces.fold(0, (n, p) => n + p.length);
  var done = 0;
  return [
    for (final piece in pieces)
      (
        from: done / total,
        to: (done += piece.length) / total,
        text: piece.replaceFirst(RegExp(r'[،.]$'), ''),
      ),
  ];
}
