import 'dart:math';

import 'package:flutter/material.dart';
import 'package:suhba/core/design_system/tokens/fonts.dart';
import 'package:suhba/features/narration/domain/narration.dart';

part 'people.dart';
part 'scenes.dart';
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
  const Film({required this.opening, required this.scenes});

  /// Shown before the film starts.
  final Scene opening;

  /// By the line it starts with ([NarrationPart.unit]); a line without its
  /// own keeps the one before.
  final Map<String, Scene> scenes;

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

Film _tale(String title, Map<String, Scene> scenes) => Film(
  opening: home(says: 'جدّي، احكِ لنا «$title»!'),
  scenes: {
    'title': home(says: 'جدّي، احكِ لنا «$title»!'),
    ...scenes,
  },
);

/// A Companion's summary. [meets] is the forefather shared with the Prophet ﷺ.
Film _summary(
  String name, {
  required String short,
  required String meets,
  required List<Scene> scenes,
}) => Film(
  opening: home(says: 'جدّي، احكِ لنا عن $name!'),
  scenes: {
    'name': title(name),
    'summary': home(grandfather: false),
    'overview.0': tree(root: meets, right: short, left: 'النبي ﷺ'),
    for (final (i, scene) in scenes.indexed) 'overview.${i + 1}': scene,
  },
);

/// The films in the app, by [NarrationTrack.id].
final films = <String, Film>{
  'companions/abu-bakr': _summary(
    'أبو بكر الصدّيق',
    short: 'أبو بكر',
    meets: 'مُرّة بن كعب',
    scenes: [makkah, cave, mosque, quran],
  ),
  'companions/umar': _summary(
    'عمر بن الخطاب',
    short: 'عمر',
    meets: 'كعب بن لؤي',
    scenes: [makkah, road(), room(_sheets), drought],
  ),
  'companions/uthman': _summary(
    'عثمان بن عفان',
    short: 'عثمان',
    meets: 'عبد مناف',
    scenes: [makkah, room(_care, night: true), room(_washing), mosque],
  ),
  'companions/ali': _summary(
    'علي بن أبي طالب',
    short: 'علي',
    meets: 'عبد المطلب',
    scenes: [makkah, lane(joined: true), mosque, room(_patched)],
  ),
  'companions/talha': _summary(
    'طلحة بن عبيد الله',
    short: 'طلحة',
    meets: 'مُرّة بن كعب',
    scenes: [makkah, desert(_underArrows), tenLamps, room(_given)],
  ),
  'companions/zubayr': _summary(
    'الزبير بن العوام',
    short: 'الزبير',
    meets: 'قُصيّ بن كلاب',
    scenes: [makkah, desert(_yellowTurban), tenLamps, room(_shield)],
  ),
  'companions/abd-al-rahman-ibn-awf': _summary(
    'عبد الرحمن بن عوف',
    short: 'عبد الرحمن',
    meets: 'كلاب بن مُرّة',
    scenes: [
      makkah,
      room(_agreement),
      desert(_rows, dawn: true),
      room(_nothing, door: true),
    ],
  ),
  'companions/sad-ibn-abi-waqqas': _summary(
    'سعد بن أبي وقاص',
    short: 'سعد',
    meets: 'كلاب بن مُرّة',
    scenes: [makkah, desert(_firstArrow), nightWatch, room(_bracelets)],
  ),
  'companions/said-ibn-zayd': _summary(
    'سعيد بن زيد',
    short: 'سعيد',
    meets: 'كعب بن لؤي',
    scenes: [makkah, desert(_shield), road(away: true), city],
  ),
  'companions/abu-ubaydah': _summary(
    'أبو عبيدة بن الجراح',
    short: 'أبو عبيدة',
    meets: 'فِهر بن مالك',
    scenes: [makkah, road(away: true), shelter, room(_given)],
  ),
  'stories/little-bird.1': _tale('طائر أبي عمير', {
    'block.0': lane(),
    'block.1': room(_birdHops),
    'block.2': room(_birdAtDoor, door: true),
    'block.3': home(grandfather: false),
  }),
  'stories/the-errand.1': _tale('أنس والحاجة', {
    'block.0': lane(),
    'block.1': lane(steps: 1),
    'block.2': market(steps: true),
    'block.3': lane(steps: 2),
    'block.4': tenYears,
    'block.5': home(grandfather: false),
  }),
  'stories/asmas-belt.1': _tale('نطاق أسماء', {
    'block.0': room(_provisions(0)),
    'block.1': room(_provisions(1)),
    'block.2': room(_provisions(2)),
    'block.3': room(_provisions(3)),
    'block.4': home(grandfather: false),
  }),
  'stories/in-the-cave.1': _tale('في الغار', {
    'block.0': cave,
    'block.1': caveNight(),
    'block.2': caveNight(sheep: true),
    'block.3': insideCave(steps: true),
    'block.4': insideCave(),
    'block.5': home(grandfather: false),
  }),
  'stories/show-me-the-market.1': _tale('دلّوني على السوق', {
    'block.0': lane(joined: true),
    'block.1': room(_coins),
    'block.2': lane(steps: 1),
    'block.3': market(goods: true),
    'block.4': home(grandfather: false),
  }),
  'stories/cup-of-milk.1': _tale('قدح اللبن', {
    'block.0': lane(noon: true),
    'block.1': lane(steps: 2),
    'block.2': room(_milk),
    'block.3': cupGoesRound,
    'block.4': room(_milk),
    'block.5': room(_milkDrunk),
    'block.6': home(grandfather: false),
  }),
  'stories/bilals-steps.1': _tale('خطوات بلال', {
    'block.0': mosque,
    'block.1': room(_sandals, night: true),
    'block.2': room(_washing),
    'block.3': home(grandfather: false),
  }),
  'stories/umm-salamahs-advice.1': _tale('رأي أم سلمة', {
    'block.0': camp(0),
    'block.1': camp(1),
    'block.2': camp(2),
    'block.3': camp(3),
    'block.4': home(grandfather: false),
  }),
};
