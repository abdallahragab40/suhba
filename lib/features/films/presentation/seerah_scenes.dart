part of 'film.dart';

// Scenes for the chapters of the Seerah. Those of the summaries and stories
// serve here too.

// ── The way ───────────────────────────────────────────────────────────────

/// Latitude and longitude of what the maps name, under the name they give it.
const _places = {
  'مكة': (21.42, 39.83),
  'المدينة': (24.47, 39.61),
  'يثرب': (24.47, 39.61),
  'الطائف': (21.27, 40.42),
  'الأبواء': (23.11, 39.09),
  'دوس': (20.10, 41.30),
  'خيبر': (25.70, 39.29),
  'تبوك': (28.38, 36.57),
  'مؤتة': (31.09, 35.70),
  'بيت المقدس': (31.78, 35.23),
  'الشام': (33.51, 36.29),
  'هرقل': (31.78, 35.23),
  'كسرى': (33.09, 44.58),
  'اليمن': (15.35, 44.20),
  'الحبشة': (14.13, 38.72),
  'نجد': (25.20, 43.90),
  'البحرين': (25.90, 49.60),
  'عُمان': (22.90, 57.50),
};

/// The seas about Arabia, roughly.
const _seas = [
  [
    // Down the African side of the Red Sea, and out.
    (29.9, 32.55), (27.8, 33.5), (26.1, 34.3), (23.9, 35.7), (22.2, 36.65),
    (19.6, 37.2), (18.0, 38.5), (15.6, 39.5), (13.0, 42.7), (11.6, 43.1),
    (10.4, 45.0), (11.3, 49.2), (11.8, 51.3), (2.0, 50.0), (2.0, 75.0),
    // Along Persia to the head of the Gulf.
    (25.3, 75.0), (25.3, 60.6), (25.6, 57.8), (27.1, 56.3), (26.6, 54.4),
    (27.6, 52.5), (28.9, 50.8), (30.1, 49.9), (29.9, 48.6), (29.4, 48.0),
    // Around Arabia and up the other side of the Red Sea.
    (28.4, 48.6), (26.6, 50.1), (25.2, 50.6), (26.1, 51.2), (24.7, 51.5),
    (24.1, 52.4), (24.4, 54.4), (25.3, 55.3), (26.3, 56.3), (24.4, 56.7),
    (23.6, 58.5), (22.5, 59.8), (20.6, 58.5), (19.0, 57.8), (17.0, 54.2),
    (15.6, 52.2), (14.5, 49.1), (13.4, 46.7), (12.8, 45.0), (12.65, 43.5),
    (14.8, 42.95), (16.9, 42.55), (19.1, 41.1), (20.15, 40.25), (21.5, 39.15),
    (22.8, 39.0), (24.1, 38.05), (25.0, 37.25), (26.2, 36.45), (27.4, 35.6),
    (28.0, 34.7), (29.5, 35.0), (28.5, 34.45), (27.75, 34.2), (28.3, 33.55),
  ],
  [
    (31.2, 29.9), (31.5, 31.1), (31.25, 32.3), (31.15, 33.8), (31.5, 34.4),
    (32.8, 35.0), (33.9, 35.45), (35.5, 35.75), (36.6, 36.1), (36.8, 34.6),
    (36.0, 32.8), (36.9, 30.7), (36.2, 29.5), (40.0, 10.0), (30.0, 10.0),
    (31.4, 27.0), //
  ],
];

/// A road over the map through [stops], in order. With [spread], a road from
/// the first to each of the others; with [inward], from each to the first.
Scene journey(
  List<String> stops, {
  bool spread = false,
  bool inward = false,
}) => (c, m) {
  final points = [for (final stop in stops) _places[stop]!];
  final lats = points.map((p) => p.$1);
  final lons = points.map((p) => p.$2);
  final lat = (lats.reduce(min) + lats.reduce(max)) / 2;
  final lon = (lons.reduce(min) + lons.reduce(max)) / 2;
  // Close enough to read, far enough to know the land.
  final scale = min(
    430 / max(2, lats.reduce(max) - lats.reduce(min)),
    820 / max(2, lons.reduce(max) - lons.reduce(min)),
  );
  Offset on((double, double) p) =>
      Offset(640 + (p.$2 - lon) * scale * 0.91, 375 - (p.$1 - lat) * scale);

  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFFF3E3BE),
    Color(0xFFE5CD9C),
  ]);
  for (final sea in _seas) {
    final path = Path()..addPolygon([for (final p in sea) on(p)], true);
    c
      ..drawPath(path, _fill(const Color(0xFF8FC1C9)))
      ..drawPath(path, _line(const Color(0x66FFFFFF), 14))
      ..drawPath(path, _line(const Color(0xFF6A9AA3), 3));
  }

  // The sea's name, where the map is near enough to have room for it.
  final sea = on((20.6, 38.1));
  if (scale > 50 && sea.dy < 640) {
    _text(
      c,
      'البحر الأحمر',
      sea,
      min(40, scale * 0.42),
      const Color(0xFF4F828C),
    );
  }

  final at = [for (final p in points) on(p)];
  final middle = at.map((p) => p.dy).reduce((a, b) => a + b) / at.length;
  final legs = [
    for (var i = 1; i < at.length; i++)
      if (!spread && !inward)
        (at[i - 1], at[i])
      else if (inward)
        (at[i], at[0])
      else
        (at[0], at[i]),
  ];
  final together = spread || inward;
  for (final (i, (from, to)) in legs.indexed) {
    final span = 0.75 / (together ? 1 : legs.length);
    final start = 0.08 + (together ? 0 : i * span);
    final way = to - from;
    final bend = Offset.lerp(from, to, 0.5)! + Offset(way.dy, -way.dx) * 0.12;
    final path = Path()
      ..moveTo(from.dx, from.dy)
      ..quadraticBezierTo(bend.dx, bend.dy, to.dx, to.dy);
    final metric = path.computeMetrics().first;
    final gone = metric.length * m.share(start, start + span);
    for (var d = 0.0; d < gone; d += 22) {
      c.drawPath(
        metric.extractPath(d, min(d + 12, gone)),
        _line(const Color(0xFF8C3B33), 7),
      );
    }
    if (gone > 0 && gone < metric.length) {
      final here = metric.getTangentForOffset(gone)!.position;
      _glow(c, here, 46, const Color(0xFFFFF3C4), 0.9);
      c.drawCircle(here, 10, _fill(const Color(0xFF8C3B33)));
    }
  }
  for (final (i, p) in at.indexed) {
    if (at.indexOf(p) < i) continue;
    final start = together || i == 0
        ? 0.0
        : 0.08 + (i - 1) * 0.75 / legs.length;
    _star(c, p, 13, const Color(0xFF124A39));
    // Names stay off the road.
    final below = p.dy > middle + 1;
    c
      ..save()
      ..translate(p.dx, p.dy + (below ? 62 : -62));
    _name(c, Offset.zero, stops[i], m.share(start, start + 0.05), gold: i == 0);
    c.restore();
  }
};

/// [all] said one after another, from the right.
Scene names(List<String> all) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFFFBF5E6),
    Color(0xFFE9DFC6),
  ]);
  _border(c);
  final inRow = all.length > 4 ? (all.length / 2).ceil() : min(all.length, 4);
  final rows = (all.length / inRow).ceil();
  for (final (i, name) in all.indexed) {
    final row = i ~/ inRow;
    final here = min(inRow, all.length - row * inRow);
    final at = Offset(
      640 + ((here - 1) / 2 - i % inRow) * (1060 / inRow),
      // Two rows stand higher, clear of a caption of two lines.
      (rows > 1 ? 312 : 360) + (row - (rows - 1) / 2) * 190,
    );
    final from = 0.05 + i * 0.7 / all.length;
    final shown = m.share(from, from + 0.06);
    if (shown == 0) continue;
    // A thread runs on from one to the next.
    if (i % inRow < here - 1) {
      c.drawLine(
        at,
        at - Offset(1060 / inRow * m.share(from, from + 0.7 / all.length), 0),
        _line(const Color(0xFFC9AD72), 5),
      );
    }
    c
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(all.length < 4 ? 1.5 : 1.12);
    _star(c, const Offset(0, -70), 12 * shown, const Color(0xFFC9AD72));
    _name(c, Offset.zero, name, shown, gold: name == 'النبي ﷺ');
    c.restore();
  }
};

/// Loaded camels over the sand, with nobody on them.
Scene caravan({int camels = 5, bool dusk = false}) => (c, m) {
  _sky(
    c,
    dusk ? const Color(0xFF4D5F94) : const Color(0xFF84BCD4),
    dusk ? const Color(0xFFF6B98C) : const Color(0xFFFCE7BF),
  );
  if (dusk) _stars(c, const Rect.fromLTWH(0, 0, 1280, 220), m.t, 40);
  final sand = dusk ? const Color(0xFFBC9283) : const Color(0xFFEACF9F);
  _hills(
    c,
    420,
    90,
    0.7,
    Color.lerp(sand, const Color(0xFF8A5A48), 0.45)!,
    m,
    1,
  );
  _dune(c, 440, 22, 0.4, sand);
  _dune(c, 570, 16, 1.8, Color.lerp(sand, const Color(0xFF9C7048), 0.18)!);
  for (var i = 0; i < camels; i++) {
    final x = 1000.0 - (4 - camels) * 60 - i * 235 + 420 - m.t * 24;
    _camel(
      c,
      Offset(x, 590 + 10 * sin(x / 160)),
      1.25,
      m.t * 3.2 + i * 1.3,
      load: const [
        Color(0xFF8C3B33),
        Color(0xFF2F5D7C),
        Color(0xFFB98F3E),
        Color(0xFF55803F),
      ][i % 4],
    );
  }
};

/// A camel that looks to the left. [kneel] is 1 when it has sat down.
void _camel(
  Canvas c,
  Offset at,
  double scale,
  double pace, {
  Color? load,
  double kneel = 0,
}) {
  const coat = Color(0xFFB98955);
  const shade = Color(0xFF946A3E);
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..scale(scale)
    ..drawOval(
      const Rect.fromLTRB(-80, -6, 74, 10),
      _fill(const Color(0x33000000)),
    );
  final low = 46 * kneel;
  for (final (x, phase, color) in const [
    (-34.0, 0.0, shade),
    (36.0, 2.2, shade),
    (-44.0, 3.1, coat),
    (46.0, 5.3, coat),
  ]) {
    final step = 11 * sin(pace + phase) * (1 - kneel);
    final knee = Offset(x + step * 0.3 - 12 * kneel, -40 + 34 * kneel);
    c
      ..drawLine(Offset(x, -78 + low), knee, _line(color, 13))
      ..drawLine(knee, Offset(x + step + 14 * kneel, -2), _line(color, 9));
  }
  c
    ..translate(0, low + 2 * sin(pace * 2) * (1 - kneel))
    ..drawPath(
      Path()
        ..moveTo(64, -92)
        ..quadraticBezierTo(78, -80, 74, -56),
      _line(shade, 5),
    )
    ..drawPath(
      Path()
        ..moveTo(-66, -92)
        ..cubicTo(-60, -116, -34, -110, -22, -118)
        ..cubicTo(-10, -152, 18, -152, 28, -118)
        ..cubicTo(48, -114, 70, -108, 66, -84)
        ..cubicTo(60, -60, 30, -62, 0, -60)
        ..cubicTo(-30, -58, -62, -62, -66, -92)
        ..close(),
      _fill(coat),
    )
    // Neck and head.
    ..drawPath(
      Path()
        ..moveTo(-52, -86)
        ..cubicTo(-84, -70, -98, -96, -96, -142),
      _line(coat, 19),
    )
    ..drawOval(const Rect.fromLTRB(-134, -158, -86, -136), _fill(coat))
    ..drawOval(const Rect.fromLTRB(-96, -166, -87, -150), _fill(shade))
    ..drawCircle(const Offset(-106, -150), 2.6, _fill(const Color(0xFF33231A)));
  if (load != null) {
    c
      ..drawPath(
        Path()
          ..moveTo(-26, -124)
          ..quadraticBezierTo(4, -164, 34, -124)
          ..lineTo(40, -74)
          ..lineTo(-32, -74)
          ..close(),
        _fill(load),
      )
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(-30, -112, 38, -70),
          const Radius.circular(12),
        ),
        _fill(Color.lerp(load, const Color(0xFFF3E3BE), 0.22)!),
      )
      ..drawLine(
        const Offset(4, -112),
        const Offset(4, -70),
        _line(const Color(0x66000000), 4),
      );
  }
  c.restore();
}

/// The elephant before Makkah, which sits down and goes no nearer.
void elephant(Canvas c, Moment m) {
  desert((c, m) {})(c, m);
  final sits = m.share(0.3, 0.42);
  final pace = m.t * 2.6;
  final still = 1 - m.share(0.24, 0.32);
  const skin = Color(0xFF8B8A90);
  const dark = Color(0xFF6E6D76);
  c
    ..save()
    ..translate(760 - 130 * m.share(0, 0.3), 596)
    ..scale(1.25)
    ..drawOval(
      const Rect.fromLTRB(-170, -10, 160, 14),
      _fill(const Color(0x33000000)),
    );
  final low = 52 * sits;
  for (final (x, phase, color) in const [
    (-62.0, 0.0, dark),
    (66.0, 2.0, dark),
    (-88.0, 3.1, skin),
    (92.0, 5.2, skin),
  ]) {
    c.drawLine(
      Offset(x, -90 + low),
      Offset(x + 9 * sin(pace + phase) * still - 26 * sits, -16),
      _line(color, 38),
    );
  }
  c
    ..translate(0, low)
    ..drawOval(const Rect.fromLTRB(-130, -230, 134, -70), _fill(skin))
    ..drawPath(
      Path()
        ..moveTo(128, -170)
        ..quadraticBezierTo(152, -140, 142, -104),
      _line(dark, 6),
    )
    ..drawPath(
      Path()
        ..moveTo(-206, -160)
        ..cubicTo(-236, -120, -222, -70, -214, -52 - 20 * sits)
        ..quadraticBezierTo(-210, -34 - 20 * sits, -232, -34 - 20 * sits),
      _line(skin, 25),
    )
    ..drawOval(const Rect.fromLTRB(-232, -248, -112, -130), _fill(skin))
    ..drawPath(
      Path()
        ..moveTo(-196, -138)
        ..quadraticBezierTo(-210, -108, -244, -112),
      _line(const Color(0xFFF3EBDA), 10),
    )
    ..drawPath(
      Path()
        ..moveTo(-140, -226)
        ..cubicTo(-86, -246, -70, -176, -98, -128)
        ..cubicTo(-130, -138, -152, -180, -140, -226)
        ..close(),
      _fill(dark),
    )
    ..drawCircle(const Offset(-190, -196), 4.5, _fill(const Color(0xFF26222A)))
    ..restore();
}

/// Sheep at pasture in the open land.
void pasture(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCF0CF));
  _hills(c, 400, 110, 0.5, const Color(0xFFB99A72), m, 1);
  _dune(c, 420, 20, 0.6, const Color(0xFFC3C08A));
  _dune(c, 540, 16, 2, const Color(0xFFABB077));
  final random = Random(8);
  for (var i = 0; i < 60; i++) {
    final at = Offset(
      random.nextDouble() * 1280,
      470 + random.nextDouble() * 230,
    );
    c.drawLine(
      at,
      at + Offset(3 * sin(m.t * 1.5 + i), -15),
      _line(const Color(0xFF7C8C4E), 4),
    );
  }
  for (final (i, (x, y)) in const [
    (320.0, 500.0),
    (470.0, 560.0),
    (640.0, 510.0),
    (760.0, 590.0),
    (900.0, 525.0),
    (1020.0, 600.0),
    (230.0, 620.0),
  ].indexed) {
    c
      ..save()
      ..translate(x - m.t * 5, y)
      ..scale(1.3);
    _sheep(c, Offset.zero, m.t * 1.4 + i);
    c.restore();
  }
}

// ── Makkah ────────────────────────────────────────────────────────────────

/// Beside the Ka'bah, where [prop] is what to look at.
Scene haram(Prop prop, {bool night = false, bool rising = false}) => (c, m) {
  _sky(
    c,
    night ? const Color(0xFF101F42) : const Color(0xFF84BCD4),
    night ? const Color(0xFF55618C) : const Color(0xFFFCE7BF),
  );
  if (night) _stars(c, const Rect.fromLTWH(0, 0, 1280, 260), m.t, 70);
  Color lit(int day, int dark) => Color(night ? dark : day);
  _hills(c, 380, 130, 0.4, lit(0xFFB08A6C, 0xFF3D3D60), m, 1);
  _hills(c, 420, 70, 2.1, lit(0xFF9A7458, 0xFF33335A), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 415, 1280, 305), [
    lit(0xFFE3C697, 0xFF54506F),
    lit(0xFFCBA776, 0xFF3C3957),
  ]);
  final random = Random(4);
  for (var x = -20.0; x < 1300; x += 66) {
    final h = 34.0 + random.nextInt(40);
    final w = 50.0 + random.nextInt(18);
    c.drawRect(
      Rect.fromLTWH(x, 436 - h, w, h + 8),
      _fill(lit(random.nextBool() ? 0xFFD8B68A : 0xFFCBA77B, 0xFF4B4868)),
    );
    _window(c, Offset(x + w * 0.4, 452 - h), 0.7, night ? 0.8 : 0);
  }
  c
    ..save()
    ..translate(-560, -262)
    ..scale(1.45);
  if (rising) {
    // New courses of stone go up to the roof.
    c.drawOval(
      const Rect.fromLTRB(500, 576, 800, 614),
      _fill(const Color(0x33000000)),
    );
    final courses = 2 + (10 * m.share(0.1, 0.9)).floor();
    for (var i = 0; i < courses; i++) {
      final y = 600.0 - (i + 1) * 14;
      c
        ..drawRect(
          Rect.fromLTRB(556, y, 700, y + 14),
          _fill(Color(i.isEven ? 0xFF8D8177 : 0xFF9A8E82)),
        )
        ..drawPath(
          Path()
            ..moveTo(700, y)
            ..lineTo(742, y + 2 - i * 0.2)
            ..lineTo(742, y + 16 - i * 0.2)
            ..lineTo(700, y + 14)
            ..close(),
          _fill(const Color(0xFF6F655E)),
        );
      for (var x = 556.0 + (i.isEven ? 0 : 18); x < 700; x += 36) {
        c.drawLine(
          Offset(x, y),
          Offset(x, y + 14),
          _line(const Color(0x55402F26), 2),
        );
      }
    }
  } else {
    _kaabah(c);
  }
  c
    ..restore()
    ..save()
    ..translate(880, 610);
  prop(c, m);
  c.restore();
};

/// The well of Zamzam, found again: the water comes up.
void _well(Canvas c, Moment m) {
  final water = m.share(0.35, 0.75);
  _shadow(c, 150);
  c
    ..drawOval(
      const Rect.fromLTRB(-130, -130, 130, -60),
      _fill(const Color(0xFF3A2E2A)),
    )
    ..save()
    ..clipPath(Path()..addOval(const Rect.fromLTRB(-130, -130, 130, -60)));
  _gradient(c, Rect.fromLTRB(-130, -50 - 70 * water, 130, -40), const [
    Color(0xFFA8DCE6),
    Color(0xFF4D93AC),
  ]);
  c
    ..restore()
    ..drawPath(
      Path()
        ..moveTo(-130, -95)
        ..quadraticBezierTo(0, -20, 130, -95)
        ..lineTo(122, -8)
        ..quadraticBezierTo(0, 44, -122, -8)
        ..close(),
      _fill(const Color(0xFFA58C70)),
    )
    ..drawOval(
      const Rect.fromLTRB(-130, -130, 130, -60),
      _line(const Color(0xFFC3AA8A), 13),
    );
  for (final (x, y) in const [(-80.0, -40.0), (-20.0, -18.0), (50.0, -30.0)]) {
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x, y), width: 54, height: 24),
        const Radius.circular(8),
      ),
      _line(const Color(0x55513A28), 4),
    );
  }
  _glow(c, const Offset(0, -110), 210, const Color(0xFFCFF3F7), 0.5 * water);
}

/// Standing stones, worshipped; with [falls], they go down one by one.
Prop _idols({bool falls = false}) => (c, m) {
  for (final (i, (x, h)) in const [
    (-220.0, 112.0),
    (-75.0, 135.0),
    (80.0, 120.0),
    (225.0, 104.0),
  ].indexed) {
    final down = falls ? m.share(0.15 + i * 0.12, 0.25 + i * 0.12) : 0.0;
    c
      ..save()
      ..translate(x, 0)
      ..drawOval(
        const Rect.fromLTRB(-44, -8, 50, 12),
        _fill(const Color(0x33000000)),
      )
      ..translate(30, 0)
      ..rotate(1.45 * down)
      ..translate(-30, 0)
      ..drawPath(
        Path()
          ..moveTo(-32, 0)
          ..lineTo(-26, -h * 0.8)
          ..quadraticBezierTo(0, -h * 1.12, 26, -h * 0.8)
          ..lineTo(32, 0)
          ..close(),
        _fill(
          Color.lerp(const Color(0xFF8B7C70), const Color(0xFF6C625C), down)!,
        ),
      );
    for (final y in const [0.35, 0.5]) {
      c.drawLine(
        Offset(-24, -h * y),
        Offset(24, -h * y),
        _line(const Color(0x44302420), 5),
      );
    }
    c.restore();
  }
  if (falls) {
    _glow(
      c,
      const Offset(-460, -190),
      420,
      const Color(0xFFFFF0B8),
      0.6 * m.share(0.6, 0.9),
    );
  }
};

/// The Black Stone on a cloth, raised by all its corners at once.
void _stoneOnCloth(Canvas c, Moment m) {
  final up = 120 * m.share(0.45, 0.8);
  _shadow(c, 170);
  c
    ..save()
    ..translate(0, -20 - up)
    ..drawPath(
      Path()
        ..moveTo(-210, -70)
        ..quadraticBezierTo(0, 20, 210, -70)
        ..lineTo(150, 12)
        ..quadraticBezierTo(0, 80, -150, 12)
        ..close(),
      _fill(const Color(0xFF2E6A55)),
    )
    ..drawPath(
      Path()
        ..moveTo(-210, -70)
        ..quadraticBezierTo(0, 20, 210, -70),
      _line(const Color(0xFFE3C480), 6),
    )
    ..drawOval(
      const Rect.fromLTRB(-58, -62, 58, 20),
      _fill(const Color(0xFF241F24)),
    )
    ..drawOval(
      const Rect.fromLTRB(-34, -52, 14, -28),
      _fill(const Color(0x33FFFFFF)),
    );
  // A light at each corner: a part for every clan.
  for (final (i, at) in const [
    Offset(210, -70),
    Offset(150, 12),
    Offset(-150, 12),
    Offset(-210, -70),
  ].indexed) {
    final on = m.share(0.08 + i * 0.08, 0.14 + i * 0.08);
    _glow(c, at, 60, const Color(0xFFFFE08A), on);
    _star(c, at, 12 * on, const Color(0xFFE3C480));
  }
  c.restore();
}

/// The stone that used to greet him.
void _greetingStone(Canvas c, Moment m) {
  final on = m.share(0.3, 0.6);
  _glow(c, const Offset(0, -50), 250, const Color(0xFFFFF0B8), 0.85 * on);
  _shadow(c, 90);
  c
    ..drawPath(
      Path()
        ..moveTo(-90, 0)
        ..quadraticBezierTo(-96, -70, -36, -100)
        ..quadraticBezierTo(40, -116, 80, -60)
        ..quadraticBezierTo(100, -20, 90, 0)
        ..close(),
      _fill(const Color(0xFF8D7B6C)),
    )
    ..drawPath(
      Path()
        ..moveTo(20, -104)
        ..quadraticBezierTo(60, -96, 80, -60)
        ..quadraticBezierTo(100, -20, 90, 0)
        ..lineTo(30, 0)
        ..close(),
      _fill(const Color(0x33200F0A)),
    );
}

/// A voice goes out.
void _voice(Canvas c, Moment m) {
  for (var i = 0; i < 4; i++) {
    final ring = (m.t * 0.2 + i / 4) % 1;
    c.drawCircle(
      const Offset(0, -90),
      20 + 430 * ring,
      _line(const Color(0xFFFFF3CF).withValues(alpha: 0.8 * (1 - ring)), 7),
    );
  }
  _glow(c, const Offset(0, -90), 120, const Color(0xFFFFF3CF), 0.95);
}

/// A mat kept in the shade of the Ka'bah.
void _seat(Canvas c, Moment m) => c
  ..drawPath(
    Path()
      ..moveTo(-170, -70)
      ..lineTo(150, -70)
      ..lineTo(200, 10)
      ..lineTo(-220, 10)
      ..close(),
    _fill(const Color(0xFF8C3B33)),
  )
  ..drawPath(
    Path()
      ..moveTo(-150, -58)
      ..lineTo(134, -58)
      ..lineTo(170, -4)
      ..lineTo(-190, -4)
      ..close(),
    _line(const Color(0xFFE0BC78), 5),
  );

/// The sheet of the boycott, hung up and eaten away.
void _eatenSheet(Canvas c, Moment m) {
  final eaten = m.share(0.4, 0.9);
  final random = Random(6);
  c
    ..save()
    ..translate(0, -170)
    ..saveLayer(const Rect.fromLTRB(-130, -150, 130, 150), Paint())
    ..drawRect(
      const Rect.fromLTRB(-130, -150, 130, 150),
      _fill(const Color(0xFFF3E3BE)),
    );
  for (var y = -84.0; y < 130; y += 30) {
    c.drawLine(
      Offset(100, y),
      Offset(-100 + random.nextDouble() * 50, y),
      _line(const Color(0xAA604A2E), 6),
    );
  }
  for (var i = 0; i < 46; i++) {
    final at = Offset(
      -125 + random.nextDouble() * 250,
      -78 + random.nextDouble() * 225,
    );
    final size =
        (12 + random.nextDouble() * 24) *
        ((eaten * 1.6 - i / 76).clamp(0.0, 1.0));
    if (size > 0) c.drawCircle(at, size, Paint()..blendMode = BlendMode.clear);
  }
  // What was left.
  c.restore();
  _text(c, 'باسمك اللهم', const Offset(0, -115), 34, const Color(0xFF3B2A12));
  c
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-150, -166, 150, -144),
        const Radius.circular(11),
      ),
      _fill(const Color(0xFFA97C4C)),
    )
    ..restore();
}

/// Mount Hira and its cave. With [light], a light comes down to it.
Scene hira({bool light = false}) => (c, m) {
  _sky(c, const Color(0xFF101F42), const Color(0xFF51608E));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 420), m.t, 130);
  _hills(c, 520, 90, 1.1, const Color(0xFF39395E), m, 1);
  final peak = Path()
    ..moveTo(250, 640)
    ..lineTo(400, 540)
    ..lineTo(470, 440)
    ..lineTo(540, 372)
    ..lineTo(580, 270)
    ..lineTo(640, 190)
    ..lineTo(690, 178)
    ..lineTo(740, 222)
    ..lineTo(790, 330)
    ..lineTo(870, 410)
    ..lineTo(930, 520)
    ..lineTo(1060, 640)
    ..close();
  c
    ..drawPath(peak, _fill(const Color(0xFF4A4568)))
    ..drawPath(
      Path()..addPolygon(const [
        Offset(690, 178),
        Offset(740, 222),
        Offset(790, 330),
        Offset(870, 410),
        Offset(930, 520),
        Offset(1060, 640),
        Offset(800, 640),
        Offset(760, 430),
        Offset(700, 300),
      ], true),
      _fill(const Color(0x33100C20)),
    );
  final on = light ? m.share(0.1, 0.5) : 0.35 + 0.05 * sin(m.t * 2);
  if (light) {
    c.drawPath(
      Path()
        ..moveTo(560, -10)
        ..lineTo(720, -10)
        ..lineTo(668, 290)
        ..lineTo(616, 290)
        ..close(),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFFFF3CF).withValues(alpha: 0.75 * on),
            const Color(0xFFFFF3CF).withValues(alpha: 0.2 * on),
          ],
        ).createShader(const Rect.fromLTWH(560, 0, 160, 290)),
    );
  }
  c.drawPath(
    _arch(const Rect.fromLTRB(612, 240, 672, 306)),
    _fill(Color.lerp(const Color(0xFF1C1626), const Color(0xFFFFE2A0), on)!),
  );
  _glow(
    c,
    const Offset(642, 280),
    light ? 300 : 110,
    const Color(0xFFFFE2A0),
    0.75 * on,
  );
  _dune(c, 610, 14, 0.8, const Color(0xFF3A3658));
  _dune(c, 660, 10, 2, const Color(0xFF2D2A4A));
};

/// A call from a height: it goes out over the houses, and windows light.
/// In Makkah from the hill of al-Safa; in Madinah at [dawn] from a roof.
Scene call({bool dawn = false}) => (c, m) {
  _sky(
    c,
    dawn ? const Color(0xFF3C4F86) : const Color(0xFF84BCD4),
    dawn ? const Color(0xFFF6B98C) : const Color(0xFFFCE7BF),
  );
  if (dawn) _stars(c, const Rect.fromLTWH(0, 0, 1280, 240), m.t, 40);
  final ground = dawn ? const Color(0xFF8F7276) : const Color(0xFFDDBE90);
  if (!dawn) _hills(c, 420, 130, 2.2, const Color(0xFFB08A6C), m, 1);
  final from = dawn ? const Offset(930, 262) : const Offset(940, 300);
  for (var i = 0; i < 4; i++) {
    final ring = (m.t * 0.22 + i / 4) % 1;
    c.drawCircle(
      from,
      60 + 760 * ring,
      _line(const Color(0xFFFFF3CF).withValues(alpha: 0.65 * (1 - ring)), 7),
    );
  }
  if (dawn) {
    for (final (x, h) in const [(90.0, 330.0), (560.0, 280.0)]) {
      _palm(c, Offset(x, 560), h, sin(m.t * 1.1 + x) * 0.04);
    }
  } else {
    c.drawPath(
      Path()
        ..moveTo(700, 600)
        ..lineTo(800, 440)
        ..lineTo(880, 360)
        ..lineTo(930, 308)
        ..lineTo(1000, 316)
        ..lineTo(1090, 420)
        ..lineTo(1300, 540)
        ..lineTo(1300, 640)
        ..close(),
      _fill(const Color(0xFF9A7458)),
    );
  }
  _gradient(c, const Rect.fromLTWH(0, 540, 1280, 180), [
    ground,
    Color.lerp(ground, const Color(0xFF6B4A3A), 0.3)!,
  ]);
  for (final (i, (x, w, h)) in const [
    (20.0, 150.0, 130.0),
    (200.0, 130.0, 100.0),
    (360.0, 170.0, 150.0),
    (560.0, 130.0, 110.0),
  ].indexed) {
    final on = m.share(0.25 + i * 0.1, 0.35 + i * 0.1);
    final r = Rect.fromLTWH(x, 590 - h, w, h);
    _house(c, r, doorAt: r.center.dx, lit: on);
    if (dawn) c.drawRect(r, _fill(const Color(0x55302A50)));
    _glow(c, r.center, 120, const Color(0xFFFFDF9A), 0.5 * on);
  }
  if (dawn) {
    _house(c, const Rect.fromLTRB(800, 280, 1060, 600), doorAt: 930);
    c.drawRect(
      const Rect.fromLTRB(800, 280, 1060, 600),
      _fill(const Color(0x44302A50)),
    );
  }
  _glow(c, from, 120, const Color(0xFFFFF3CF), 0.9);
};

/// The heavy rock on the burning sand.
void _rock(Canvas c, Moment m) {
  _glow(c, const Offset(0, -420), 320, const Color(0xFFFFF0B0), 0.95);
  c.drawCircle(const Offset(0, -440), 56, _fill(const Color(0xFFFFF4C6)));
  _shadow(c, 170);
  c
    ..drawPath(
      Path()
        ..moveTo(-165, 0)
        ..lineTo(-150, -90)
        ..lineTo(-80, -160)
        ..lineTo(50, -170)
        ..lineTo(140, -100)
        ..lineTo(165, 0)
        ..close(),
      _fill(const Color(0xFF8A6B55)),
    )
    ..drawPath(
      Path()
        ..moveTo(50, -170)
        ..lineTo(140, -100)
        ..lineTo(165, 0)
        ..lineTo(50, 0)
        ..lineTo(20, -90)
        ..close(),
      _fill(const Color(0x33301810)),
    );
  // Heat rises from the sand.
  for (var i = 0; i < 7; i++) {
    final x = -420.0 + i * 140;
    final path = Path()..moveTo(x, 40);
    for (var y = 40.0; y > -70; y -= 10) {
      path.lineTo(x + 9 * sin(y / 17 + m.t * 3 + i), y);
    }
    c.drawPath(path, _line(const Color(0x44FFFFFF), 5));
  }
}

/// The ravine where they were shut in. By night a loaded camel comes to it.
void ravine(Canvas c, Moment m) {
  _sky(c, const Color(0xFF101F42), const Color(0xFF51608E));
  _stars(c, const Rect.fromLTWH(300, 0, 680, 300), m.t, 70);
  _crescent(c, const Offset(700, 110), 30);
  _dune(c, 470, 10, 0.6, const Color(0xFF5A5672));
  for (final (x, y, s) in const [
    (520.0, 500.0, 0.6),
    (650.0, 485.0, 0.55),
    (770.0, 505.0, 0.62),
  ]) {
    _tent(c, Offset(x, y), s, m.share(0.6, 0.85), 1, m.t + x);
  }
  c
    ..drawPath(
      Path()..addPolygon(const [
        Offset(-10, 80),
        Offset(140, 120),
        Offset(250, 260),
        Offset(360, 330),
        Offset(430, 520),
        Offset(330, 720),
        Offset(-10, 720),
      ], true),
      _fill(const Color(0xFF3A3553)),
    )
    ..drawPath(
      Path()..addPolygon(const [
        Offset(1290, 40),
        Offset(1120, 130),
        Offset(1040, 250),
        Offset(910, 340),
        Offset(860, 520),
        Offset(960, 720),
        Offset(1290, 720),
      ], true),
      _fill(const Color(0xFF332F4C)),
    );
  _camel(
    c,
    Offset(960 - 260 * m.share(0.1, 0.65), 660),
    0.9,
    m.t * 3.2 * (1 - m.share(0.6, 0.66)),
    load: const Color(0xFFB98F3E),
  );
}

// ── Al-Ta'if, al-Aqsa and al-Aqabah ───────────────────────────────────────

/// The way out of a town that would not hear, strewn with stones.
void stonyRoad(Canvas c, Moment m) {
  _sky(c, const Color(0xFF8FA9B8), const Color(0xFFF0D9B4));
  _hills(c, 410, 250, 0.3, const Color(0xFF9C8071), m, 1);
  _hills(c, 430, 130, 1.9, const Color(0xFF8A6C5C), m, 1);
  _dune(c, 440, 14, 0.2, const Color(0xFFD9BA8C));
  for (final (x, w, h) in const [
    (30.0, 120.0, 100.0),
    (140.0, 100.0, 76.0),
    (230.0, 130.0, 116.0),
    (350.0, 90.0, 70.0),
  ]) {
    _house(c, Rect.fromLTWH(x, 466 - h, w, h), doorAt: x + w * 0.5);
  }
  c.drawRect(
    const Rect.fromLTRB(-10, 446, 400, 482),
    _fill(const Color(0xFFA98762)),
  );
  _dune(c, 530, 16, 1.4, const Color(0xFFCFAE7F));
  _walk(
    c,
    const Offset(440, 490),
    const Offset(1240, 630),
    m.share(0.05, 0.8),
    1.2,
  );
  final random = Random(14);
  for (var i = 0; i < 44; i++) {
    final along = random.nextDouble();
    final at =
        Offset.lerp(const Offset(440, 490), const Offset(1240, 640), along)! +
        Offset(
          (random.nextDouble() - 0.5) * 120,
          (random.nextDouble() - 0.5) * 110 * (0.4 + along),
        );
    final shown = m.share(along * 0.6, along * 0.6 + 0.05);
    final r = (7 + 12 * random.nextDouble()) * (0.5 + along) * shown;
    c
      ..drawOval(
        Rect.fromCenter(
          center: at + Offset(0, r * 0.6),
          width: r * 2.4,
          height: r,
        ),
        _fill(const Color(0x33000000)),
      )
      ..drawOval(
        Rect.fromCenter(center: at, width: r * 2.2, height: r * 1.6),
        _fill(const Color(0xFF85705F)),
      );
  }
}

/// A cloud's shade over the mountains about Makkah, which stay in their place.
void shade(Canvas c, Moment m) {
  _sky(c, const Color(0xFF7FB2CC), const Color(0xFFFCE7BF));
  _glow(c, const Offset(950, 110), 260, const Color(0xFFFFF0B0), 0.9);
  _hills(c, 540, 270, 0.4, const Color(0xFFA9805A), m, 1);
  _hills(c, 560, 180, 2.2, const Color(0xFF94694A), m, 1);
  _dune(c, 560, 12, 0.5, const Color(0xFFE3C697));
  final at = 1180 - 560 * m.share(0, 0.6);
  _glow(
    c,
    Offset(at, 130),
    420,
    const Color(0xFFFFF6DC),
    0.6 * m.share(0.4, 0.8),
  );
  for (final (x, y, r) in const [
    (-150.0, 20.0, 60.0),
    (-70.0, -18.0, 84.0),
    (30.0, -30.0, 96.0),
    (120.0, 4.0, 70.0),
    (190.0, 26.0, 46.0),
  ]) {
    c.drawCircle(Offset(at + x, 150 + y), r, _fill(const Color(0xFFFFFDF6)));
  }
  c
    ..drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(at - 210, 150, at + 236, 222),
        const Radius.circular(36),
      ),
      _fill(const Color(0xFFFFFDF6)),
    )
    ..drawOval(
      Rect.fromCenter(center: Offset(at, 640), width: 560, height: 70),
      _fill(const Color(0x33402510)),
    );
}

/// A bunch of grapes in a dish, under the vine.
void _grapes(Canvas c, Moment m) {
  _shadow(c, 150);
  c.drawPath(
    Path()
      ..moveTo(-150, -50)
      ..quadraticBezierTo(0, 60, 150, -50)
      ..close(),
    _fill(const Color(0xFFB5653F)),
  );
  for (var row = 0; row < 5; row++) {
    for (var i = 0; i < 7 - row; i++) {
      final at = Offset((i - (6 - row) / 2) * 31, -64.0 - row * 25);
      c
        ..drawCircle(at, 18, _fill(const Color(0xFF6E4A7E)))
        ..drawCircle(
          at - const Offset(6, 6),
          5,
          _fill(const Color(0x88FFFFFF)),
        );
    }
  }
  c
    ..drawLine(
      const Offset(0, -176),
      const Offset(16, -216),
      _line(const Color(0xFF6B5A30), 9),
    )
    ..drawPath(
      Path()
        ..moveTo(12, -200)
        ..quadraticBezierTo(60, -250, 110, -206)
        ..quadraticBezierTo(70, -170, 12, -200)
        ..close(),
      _fill(const Color(0xFF659457)),
    );
  _glow(
    c,
    const Offset(0, -110),
    260,
    const Color(0xFFFFE9AE),
    0.55 * m.share(0.4, 0.8),
  );
}

/// The night journey: a light from the sanctuary in Jerusalem to the sky.
void aqsa(Canvas c, Moment m) {
  _sky(c, const Color(0xFF0D1B3A), const Color(0xFF4D6A94));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 470), m.t, 190);
  _hills(c, 520, 60, 0.6, const Color(0xFF3B4268), m, 1);
  final up = m.share(0.2, 0.75);
  c.drawPath(
    Path()
      ..moveTo(600, 480)
      ..lineTo(680, 480)
      ..lineTo(680 + 60 * up, 480 - 500 * up)
      ..lineTo(600 - 60 * up, 480 - 500 * up)
      ..close(),
    Paint()
      ..shader = const LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        colors: [Color(0xCCFFF0C0), Color(0x33FFF0C0)],
      ).createShader(const Rect.fromLTWH(540, 0, 200, 480)),
  );
  _glow(c, const Offset(640, 470), 330, const Color(0xFFFFE9AE), 0.8);
  // The wall of the sanctuary on its hill, with the town about it.
  final random = Random(21);
  for (var x = 120.0; x < 1160; x += 54) {
    final h = 34.0 + random.nextInt(46);
    c.drawRect(
      Rect.fromLTWH(x, 560 - h, 56, h + 40),
      _fill(const Color(0xFF4C4B70)),
    );
    _window(c, Offset(x + 28, 576 - h), 0.7, random.nextDouble() * 0.8);
  }
  c.drawRect(
    const Rect.fromLTRB(330, 478, 950, 590),
    _fill(const Color(0xFF8D8098)),
  );
  for (var x = 330.0; x < 950; x += 31) {
    c.drawRect(Rect.fromLTWH(x, 466, 17, 14), _fill(const Color(0xFF8D8098)));
  }
  for (var i = 0; i < 7; i++) {
    c.drawPath(
      _arch(Rect.fromLTWH(364 + i * 80.0, 504, 52, 86)),
      _fill(i == 3 ? const Color(0xFFFFE6AC) : const Color(0xFF4E466A)),
    );
  }
  _dune(c, 596, 10, 0.5, const Color(0xFF30345A));
}

/// A pass between hills by night, where [count] lights come together.
Scene pass(int count) => (c, m) {
  _sky(c, const Color(0xFF101F42), const Color(0xFF51608E));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 320), m.t, 100);
  _crescent(c, const Offset(1010, 120), 32);
  _hills(c, 470, 190, 0.1, const Color(0xFF3D3D60), m, 1);
  _dune(c, 480, 12, 0.6, const Color(0xFF55516E));
  _dune(c, 610, 10, 2, const Color(0xFF474361));
  final random = Random(17);
  final middle = m.share(0.15, 0.7);
  for (var i = 0; i < count; i++) {
    final angle = i * 2.4;
    final spread = sqrt((i + 0.6) / count);
    final far = Offset(
      (i.isEven ? 60 : 1220) + random.nextDouble() * 60,
      490 + random.nextDouble() * 180,
    );
    final near = Offset(
      640 + 290 * spread * cos(angle),
      580 + 70 * spread * sin(angle),
    );
    final at = Offset.lerp(far, near, middle)!;
    _glow(c, at, 52, const Color(0xFFFFD98A), 0.75 + 0.1 * sin(m.t * 5 + i));
    c.drawCircle(at, 7, _fill(const Color(0xFFFFF0C4)));
  }
  _glow(
    c,
    const Offset(640, 575),
    330,
    const Color(0xFFFFE9AE),
    0.6 * m.share(0.65, 0.9),
  );
};

// ── The emigration ────────────────────────────────────────────────────────

/// Goods left with one who keeps them: each has its owner's mark.
void _trusts(Canvas c, Moment m) {
  _shadow(c, 220);
  for (final (i, (x, color)) in const [
    (-170.0, Color(0xFF8C5A3C)),
    (-58.0, Color(0xFF5E7F68)),
    (58.0, Color(0xFFB08A3E)),
    (170.0, Color(0xFF7A4A5C)),
  ].indexed) {
    c
      ..drawPath(
        Path()
          ..moveTo(x - 46, 0)
          ..cubicTo(x - 70, -60, x - 30, -90, x - 16, -108)
          ..lineTo(x - 26, -136)
          ..lineTo(x + 26, -136)
          ..lineTo(x + 16, -108)
          ..cubicTo(x + 30, -90, x + 70, -60, x + 46, 0)
          ..close(),
        _fill(color),
      )
      ..drawLine(
        Offset(x - 18, -108),
        Offset(x + 18, -108),
        _line(const Color(0xFFE3C480), 8),
      );
    final on = m.share(0.2 + i * 0.13, 0.28 + i * 0.13);
    _star(c, Offset(x, -50), 15 * on, const Color(0xFFF3E3BE));
  }
}

/// A green cloak spread over a bed, by night.
void _bed(Canvas c, Moment m) => c
  ..drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTRB(-230, -50, 230, 6),
      const Radius.circular(14),
    ),
    _fill(const Color(0xFF8A6542)),
  )
  ..drawPath(
    Path()
      ..moveTo(-214, -48)
      ..cubicTo(-150, -110, -60, -84, 20, -92)
      ..cubicTo(110, -100, 190, -80, 216, -48)
      ..lineTo(206, -16)
      ..quadraticBezierTo(0, 12, -206, -16)
      ..close(),
    _fill(const Color(0xFF3F7A5C)),
  )
  ..drawPath(
    Path()
      ..moveTo(-150, -74)
      ..quadraticBezierTo(-40, -50, 60, -74)
      ..moveTo(-60, -48)
      ..quadraticBezierTo(60, -30, 170, -52),
    _line(const Color(0x442B2030), 6),
  );

/// Food for the road, tied with half of a belt.
void _belt(Canvas c, Moment m) {
  final tied = m.share(0.45, 0.7);
  _shadow(c, 150);
  c
    ..drawPath(
      Path()
        ..moveTo(-120, 0)
        ..cubicTo(-170, -90, -60, -130, -34, -150)
        ..lineTo(-70, -206)
        ..quadraticBezierTo(0, -180, 70, -206)
        ..lineTo(34, -150)
        ..cubicTo(60, -130, 170, -90, 120, 0)
        ..close(),
      _fill(const Color(0xFFC9A06A)),
    )
    ..drawPath(
      Path()
        ..moveTo(-70, -206)
        ..quadraticBezierTo(0, -180, 70, -206)
        ..quadraticBezierTo(0, -226, -70, -206)
        ..close(),
      _fill(const Color(0xFF9B7440)),
    );
  const cloth = Color(0xFF9C4450);
  for (final (i, side) in const [-1.0, 1.0].indexed) {
    // One belt, parted: one half ties the food.
    final apart = 60 + 150 * m.share(0.1, 0.35);
    final at = i == 0
        ? Offset.lerp(Offset(-apart - 130, -30), const Offset(0, -150), tied)!
        : Offset(apart + 130, -30);
    final half = i == 0 ? 90 - 48 * tied : 90.0;
    c.drawPath(
      Path()
        ..moveTo(at.dx - half, at.dy)
        ..quadraticBezierTo(at.dx, at.dy + 14 * side, at.dx + half, at.dy),
      _line(cloth, 20),
    );
  }
  if (tied > 0.9) {
    for (final side in const [-1.0, 1.0]) {
      c.drawLine(
        const Offset(0, -150),
        Offset(34 * side, -104),
        _line(cloth, 13),
      );
    }
  }
}

/// Two camels go on ahead; the tracks of a horse behind them sink.
void sinkingTracks(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 400, 60, 1.6, const Color(0xFFC9A27A), m, 1);
  _dune(c, 420, 14, 0.2, const Color(0xFFEACF9F));
  _dune(c, 520, 12, 1.4, const Color(0xFFE2C28E));
  for (var i = 0; i < 2; i++) {
    _camel(
      c,
      Offset(400 + i * 110 - 130 * m.share(0, 1), 478),
      0.55,
      m.t * 3.4 + i * 2,
      load: i == 0 ? const Color(0xFF55803F) : const Color(0xFF8C3B33),
    );
  }
  final ridden = m.share(0.1, 0.5);
  const steps = 22;
  for (var i = 0; i < steps * ridden; i++) {
    final at = Offset(1250 - i * 29.0, 648 - i * 3.4 + (i.isEven ? 8 : -8));
    final deep = i < 15 ? 0.0 : (i - 14) / 7;
    c
      ..drawOval(
        Rect.fromCenter(
          center: at,
          width: 22 + 34 * deep,
          height: 11 + 17 * deep,
        ),
        _fill(const Color(0xFF9A7145)),
      )
      ..drawOval(
        Rect.fromCenter(
          center: at + Offset(0, 4 * deep),
          width: 12 + 24 * deep,
          height: 5 + 10 * deep,
        ),
        _fill(const Color(0xFF6B4A2C)),
      );
  }
  // Dust where it stopped.
  for (var i = 0; i < 9; i++) {
    final life = m.share(0.42 + i * 0.012, 0.8);
    if (life == 0 || life == 1) continue;
    c.drawCircle(
      Offset(640 + (i - 4) * 30, 575 - 90 * life - 8.0 * (i % 3)),
      26 + 40 * life,
      _fill(const Color(0xFFD9BB8C).withValues(alpha: 0.5 * (1 - life))),
    );
  }
  // The promise of safety written for him.
  final written = m.share(0.6, 0.68);
  if (written == 0) return;
  c
    ..save()
    ..translate(1000, 560)
    ..scale(0.8 * written);
  _letter()(c, m);
  c.restore();
}

/// Madinah waits: from its palms a road looks out on black stones, until two
/// camels come.
void waiting(Canvas c, Moment m) {
  _sky(c, const Color(0xFF6FB2D6), const Color(0xFFFDF0CF));
  _glow(c, const Offset(330, 120), 240, const Color(0xFFFFF0B0), 0.9);
  _hills(c, 390, 50, 1, const Color(0xFFC9A27A), m, 1);
  _dune(c, 410, 10, 0.4, const Color(0xFFEACF9F));
  final random = Random(19);
  for (var i = 0; i < 90; i++) {
    final near = random.nextDouble();
    final r = 5 + 22 * near;
    c.drawOval(
      Rect.fromCenter(
        center: Offset(random.nextDouble() * 880, 430 + 260 * near),
        width: r * 2.2,
        height: r * 1.3,
      ),
      _fill(Color(i.isEven ? 0xFF4F4746 : 0xFF625755)),
    );
  }
  final come = m.share(0.35, 1);
  for (var i = 0; i < 2; i++) {
    c
      ..save()
      ..translate(120 + i * 70 + 430 * come, 440 + 60 * come)
      ..scale(-1, 1);
    _camel(
      c,
      Offset.zero,
      0.28 + 0.42 * come,
      m.t * 3.4 + i * 2,
      load: i == 0 ? const Color(0xFF8C3B33) : const Color(0xFF55803F),
    );
    c.restore();
  }
  c.drawPath(
    Path()
      ..moveTo(800, 720)
      ..quadraticBezierTo(920, 590, 1290, 590)
      ..lineTo(1290, 720)
      ..close(),
    _fill(const Color(0xFFDDBC88)),
  );
  // A tower of the town among its palms.
  _house(c, const Rect.fromLTRB(1010, 210, 1160, 620), doorAt: 1085);
  for (final (x, h) in const [
    (930.0, 330.0),
    (1200.0, 380.0),
    (1250.0, 300.0),
  ]) {
    _palm(c, Offset(x, 640), h, sin(m.t * 1.1 + x) * 0.04);
  }
}

/// The camel kneels in the yard where the mosque will stand.
void kneels(Canvas c, Moment m) {
  lane()(c, m);
  final walks = 1 - m.share(0.45, 0.55);
  _glow(
    c,
    const Offset(640, 550),
    360,
    const Color(0xFFFFE9AE),
    0.75 * m.share(0.7, 0.95),
  );
  _camel(
    c,
    Offset(960 - 290 * m.share(0.05, 0.55), 592),
    1.35,
    m.t * 3 * walks,
    load: const Color(0xFF8C3B33),
    kneel: m.share(0.58, 0.75),
  );
}

// ── Madinah ───────────────────────────────────────────────────────────────

/// In the Prophet's ﷺ mosque, where [prop] is what to look at.
Scene inMosque(Prop prop) => (c, m) {
  mosque(c, m);
  c
    ..save()
    ..translate(640, 615);
  prop(c, m);
  c.restore();
};

/// Bricks of mud, and the wall they go into.
void _bricks(Canvas c, Moment m) {
  for (var i = 0; i < 15; i++) {
    final on = m.share(0.05 + i * 0.055, 0.1 + i * 0.055);
    if (on == 0) continue;
    final row = i ~/ 5;
    final at = Offset(
      -190.0 + (i % 5) * 92 + (row.isEven ? 0 : 20),
      -22.0 - row * 44 - 120 * (1 - on),
    );
    final r = Rect.fromCenter(center: at, width: 86, height: 40);
    c
      ..drawRect(r, _fill(Color(i.isEven ? 0xFFB0804F : 0xFFA37445)))
      ..drawRect(r, _line(const Color(0x66583A1E), 3));
  }
}

/// The palm trunk he spoke beside, and the pulpit that took its place.
void _trunkAndPulpit(Canvas c, Moment m) {
  final shown = m.share(0.25, 0.4);
  for (var i = 0; i < 3; i++) {
    final rise = Rect.fromLTRB(60.0 + i * 56, -62.0 - i * 56, 260, 0);
    c
      ..drawRect(rise, _fill(const Color(0xFF9B6B3C).withValues(alpha: shown)))
      ..drawLine(
        rise.topLeft,
        rise.topRight,
        _line(const Color(0xFFC9955E).withValues(alpha: shown), 8),
      );
  }
  // It leans, and is at rest again.
  final grief = m.share(0.45, 0.55) * (1 - m.share(0.75, 0.85));
  c
    ..save()
    ..translate(-150, 0)
    ..rotate(0.03 * sin(m.t * 9) * grief + 0.05 * grief);
  _glow(
    c,
    const Offset(0, -120),
    210,
    const Color(0xFFFFE9AE),
    0.8 * m.share(0.75, 0.9),
  );
  _gradient(c, const Rect.fromLTWH(-30, -230, 60, 230), const [
    Color(0xFF8A6542),
    Color(0xFF6B4A2C),
  ]);
  for (var y = -216.0; y < -6; y += 24) {
    c.drawLine(
      Offset(-30, y),
      Offset(30, y + 10),
      _line(const Color(0x66402810), 5),
    );
  }
  c.restore();
}

/// From above: Madinah, and the way it faces, which turns from Jerusalem in
/// the north to Makkah in the south.
void qiblah(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFFF3E3BE),
    Color(0xFFE5CD9C),
  ]);
  _border(c);
  const here = Offset(640, 360);
  final turn = m.share(0.4, 0.65);
  // Bearings from Madinah: Jerusalem is 333 degrees from north, Makkah 176.
  double angle(double bearing) => (bearing - 90) * pi / 180;
  final way = angle(333 + (176 - 333) * turn);
  final tip = here + Offset(cos(way), sin(way)) * 165;
  _glow(c, tip, 170, const Color(0xFFFFF3C4), 0.95);
  c.drawLine(here, tip, _line(const Color(0xFF8C3B33), 11));
  _star(c, here, 24, const Color(0xFF124A39));
  _star(c, tip, 13, const Color(0xFF8C3B33));
  void place(String name, double bearing, {bool gold = false}) => _name(
    c,
    here + Offset(cos(angle(bearing)), sin(angle(bearing))) * 245,
    name,
    1,
    gold: gold,
  );
  place('بيت المقدس', 333);
  place('الكعبة', 176, gold: turn > 0.9);
  _name(c, here + const Offset(210, 0), 'المدينة', 1);
}

// ── Battles and the opening ───────────────────────────────────────────────

/// The wells of Badr, and rain over them.
void badr(Canvas c, Moment m) {
  desert((c, m) {
    for (final (x, s) in const [(-330.0, 0.62), (0.0, 0.9), (350.0, 0.62)]) {
      c
        ..save()
        ..translate(x, 20)
        ..scale(s);
      _well(c, m);
      c.restore();
    }
  }, dawn: true)(c, m);
  for (final (x, h) in const [(110.0, 250.0), (1180.0, 280.0)]) {
    _palm(c, Offset(x, 560), h, sin(m.t * 1.1 + x) * 0.04);
  }
  final random = Random(23);
  final rain = m.share(0.1, 0.25) * (1 - m.share(0.75, 0.95));
  for (var i = 0; i < 90; i++) {
    final x = random.nextDouble() * 1320;
    final y = (random.nextDouble() * 720 + m.t * 620) % 760 - 40;
    c.drawLine(
      Offset(x, y),
      Offset(x - 5, y + 22),
      _line(const Color(0xFFDCEBF5).withValues(alpha: 0.55 * rain), 3),
    );
  }
}

/// Mount Uhud and the archers' hill: their fires, then most of them gone.
Scene uhud({bool left = false}) => (c, m) {
  _sky(c, const Color(0xFF7FB2CC), const Color(0xFFFCE3B4));
  final ridge = Path()..moveTo(0, 480);
  for (var x = 0.0; x <= 1280; x += 32) {
    ridge.lineTo(
      x,
      300 +
          150 * pow((x - 640).abs() / 640, 2) -
          34 * sin(x / 47).abs() -
          20 * sin(x / 19 + 1).abs(),
    );
  }
  c.drawPath(
    ridge
      ..lineTo(1280, 480)
      ..close(),
    _fill(const Color(0xFFA5624A)),
  );
  _dune(c, 460, 12, 0.6, const Color(0xFFDDB98A));
  // The archers' hill.
  c.drawPath(
    Path()
      ..moveTo(720, 620)
      ..quadraticBezierTo(800, 500, 930, 490)
      ..quadraticBezierTo(1080, 500, 1180, 620)
      ..close(),
    _fill(const Color(0xFFB57C58)),
  );
  for (var i = 0; i < 10; i++) {
    // Bows on the hill. Two stay.
    final gone = left && i != 4 && i != 5
        ? m.share(0.25 + i * 0.03, 0.4 + i * 0.03)
        : 0.0;
    final at = Offset(
      800 + i * 30.0 - 330 * gone,
      500 + 5.0 * pow(i - 4.5, 2) * 0.6 + 120 * gone,
    );
    c.drawPath(
      Path()
        ..moveTo(at.dx, at.dy - 46)
        ..quadraticBezierTo(at.dx - 24, at.dy - 23, at.dx, at.dy)
        ..close(),
      _line(
        const Color(0xFF4A2A18).withValues(alpha: 1 - m.share(0.5, 0.7) * gone),
        5,
      ),
    );
  }
  _dune(c, 625, 10, 2, const Color(0xFFCBA272));
  if (left) {
    c.drawRect(
      Offset.zero & filmSize,
      _fill(Color.fromRGBO(60, 36, 40, 0.4 * m.share(0.5, 0.9))),
    );
  }
};

/// A wind by night puts out the fires of a camp and takes its tents.
void wind(Canvas c, Moment m) {
  _sky(c, const Color(0xFF1A2440), const Color(0xFF5E6384));
  _dune(c, 440, 12, 0.6, const Color(0xFF58536A));
  final blow = m.share(0.15, 0.5);
  for (final (i, (x, y, s)) in const [
    (200.0, 480.0, 0.8),
    (480.0, 465.0, 0.72),
    (780.0, 468.0, 0.74),
    (1060.0, 485.0, 0.82),
    (340.0, 600.0, 1.1),
    (900.0, 600.0, 1.1),
  ].indexed) {
    final away = m.share(0.4 + i * 0.05, 0.7 + i * 0.05);
    c
      ..save()
      ..translate(x - 900 * away, y - 130 * away)
      ..rotate(-0.12 * blow * (1 + 0.5 * sin(m.t * 9 + i)) - 0.9 * away);
    _tent(c, Offset.zero, s, 1 - blow, 1, m.t * (1 + 5 * blow) + i);
    c.restore();
  }
  final random = Random(29);
  for (var i = 0; i < 34; i++) {
    final y = random.nextDouble() * 720;
    final x = 1500 - (random.nextDouble() * 1700 + m.t * (500 + i * 12)) % 1800;
    c.drawPath(
      Path()
        ..moveTo(x, y)
        ..quadraticBezierTo(x + 90, y - 14, x + 190, y + 6),
      _line(const Color(0xFFE8DCC8).withValues(alpha: 0.4 * blow), 4),
    );
  }
}

/// Doors close in Makkah, and it is safe behind them.
void safeDoors(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 330, 150, 0.4, const Color(0xFFB08A6C), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 500, 1280, 220), const [
    Color(0xFFE3C697),
    Color(0xFFCBA776),
  ]);
  for (final (i, (x, w, h)) in const [
    (40.0, 220.0, 240.0),
    (280.0, 200.0, 200.0),
    (500.0, 280.0, 290.0),
    (800.0, 200.0, 210.0),
    (1020.0, 220.0, 250.0),
  ].indexed) {
    final r = Rect.fromLTWH(x, 560 - h, w, h);
    final on = m.share(0.1 + i * 0.12, 0.22 + i * 0.12);
    _house(c, r, doorAt: r.center.dx, lit: on);
    _glow(c, Offset(r.center.dx, 520), 150, const Color(0xFFFFE9AE), 0.8 * on);
  }
}

/// A letter with its seal; with [torn], it is torn in two.
Prop _letter({bool torn = false}) => (c, m) {
  final apart = torn ? m.share(0.4, 0.55) : 0.0;
  _shadow(c, 170);
  for (final side in const [-1.0, 1.0]) {
    c
      ..save()
      ..translate(side * 70 * apart, -20)
      ..rotate(side * 0.16 * apart);
    final half = Path()
      ..moveTo(0, -250)
      ..lineTo(side * 150, -250)
      ..lineTo(side * 150, 0)
      ..lineTo(0, 0);
    for (var y = 0.0; y > -250; y -= 25) {
      half.lineTo((y / 25).round().isEven || apart == 0 ? 0 : 9, y);
    }
    c.drawPath(half..close(), _fill(const Color(0xFFF6E8C4)));
    for (var y = -210.0; y < -80; y += 32) {
      c.drawLine(
        Offset(side * 16, y),
        Offset(side * 118, y),
        _line(const Color(0xAA604A2E), 7),
      );
    }
    c.restore();
  }
  final seal = m.share(0.1, 0.25) * (1 - apart);
  c.drawCircle(const Offset(0, -62), 36 * seal, _fill(const Color(0xFF8C3B33)));
  _star(c, const Offset(0, -62), 14 * seal, const Color(0xFFE3C480));
};

// ── The farewell ──────────────────────────────────────────────────────────

/// The plain of Arafah at [dusk] or by day, filled with tents.
Scene arafah({bool dusk = false}) => (c, m) {
  final low = dusk ? m.share(0, 1) : 0.0;
  _sky(
    c,
    Color.lerp(const Color(0xFF7FB8D6), const Color(0xFF3C4678), low)!,
    Color.lerp(const Color(0xFFFCE7BF), const Color(0xFFE39A6C), low)!,
  );
  final sun = Offset(980, 190 + 250 * low);
  _glow(c, sun, 260, const Color(0xFFFFE7A8), 0.9);
  c.drawCircle(sun, 46, _fill(const Color(0xFFFFF0C4)));
  _hills(
    c,
    420,
    90,
    0.8,
    Color.lerp(const Color(0xFFBE9A78), const Color(0xFF6C5168), low)!,
    m,
    1,
  );
  final ground = Color.lerp(
    const Color(0xFFE6CB9A),
    const Color(0xFF9A7478),
    low,
  )!;
  _dune(c, 430, 8, 0.6, ground);
  // The hill, of great stones.
  final random = Random(31);
  for (var i = 0; i < 60; i++) {
    final up = random.nextDouble();
    c.drawOval(
      Rect.fromCenter(
        center: Offset(
          470 + (random.nextDouble() - 0.5) * 380 * (1 - up),
          440 - 150 * up,
        ),
        width: 66,
        height: 50,
      ),
      _fill(
        Color.lerp(
          Color(i.isEven ? 0xFF9A7B62 : 0xFF8A6C56),
          const Color(0xFF5A4558),
          low,
        )!,
      ),
    );
  }
  for (var row = 0; row < 4; row++) {
    final scale = 0.26 + row * 0.12;
    for (var i = 0; i < 10 - row; i++) {
      final from = 0.02 * ((i * 5 + row * 3) % 17);
      final shown = dusk ? 1.0 : m.share(from, from + 0.12);
      if (shown == 0) continue;
      _tent(
        c,
        Offset(
          (i + (row.isEven ? 0.15 : 0.6)) * 1280 / (9.4 - row),
          470 + row * (44 + row * 12.0),
        ),
        scale * shown,
        low * 0.35,
        low * 0.6,
        m.t + i,
      );
    }
  }
};

/// The tooth-stick that was brought to him.
void _siwak(Canvas c, Moment m) {
  _glow(
    c,
    const Offset(0, -30),
    300,
    const Color(0xFFFFF3CF),
    m.share(0.2, 0.7),
  );
  c
    ..drawLine(
      const Offset(-110, -14),
      const Offset(96, -40),
      _line(const Color(0xFF8A6542), 22),
    )
    ..drawLine(
      const Offset(60, -36),
      const Offset(96, -40),
      _line(const Color(0xFFC9A878), 22),
    );
  for (var i = -3; i < 4; i++) {
    c.drawLine(
      Offset(100, -40.0 + i * 2.5),
      Offset(128, -44.0 + i * 5),
      _line(const Color(0xFFE8D3A8), 4),
    );
  }
}

/// A door with its curtain, onto the mosque. With [lifted] it is drawn aside
/// for a while; otherwise it hangs still and the day goes.
Scene curtain({bool lifted = false}) => (c, m) {
  final open = lifted ? m.share(0.15, 0.3) * (1 - m.share(0.8, 0.95)) : 0.0;
  final night = lifted ? 0.0 : m.share(0.1, 0.9);
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFFD0A878),
    Color(0xFFB58A5A),
  ]);
  for (var row = 0; row < 14; row++) {
    for (var x = row.isEven ? -40.0 : -80.0; x < 1280; x += 84) {
      c.drawRect(
        Rect.fromLTWH(x, row * 42, 80, 38),
        _line(const Color(0x225B3A1E), 2),
      );
    }
  }
  _gradient(c, const Rect.fromLTWH(0, 580, 1280, 140), const [
    Color(0xFFE0C08E),
    Color(0xFFC39E6A),
  ]);
  const door = Rect.fromLTRB(510, 170, 770, 600);
  c
    ..drawRect(door.inflate(16), _fill(const Color(0xFF7A5636)))
    ..drawRect(door, _fill(const Color(0xFFFFEFC4)));
  _glow(c, door.center, 380, const Color(0xFFFFF3CF), 0.9 * open);
  final edge = door.right - 190 * open;
  final cloth = Path()
    ..moveTo(door.left, door.top)
    ..lineTo(door.right, door.top);
  if (open > 0) {
    cloth
      ..quadraticBezierTo(edge, 330, door.left + 60 - 30 * open, 600)
      ..lineTo(door.left, 600);
  } else {
    cloth
      ..lineTo(door.right, 600)
      ..lineTo(door.left, 600);
  }
  c
    ..drawPath(cloth..close(), _fill(const Color(0xFF6E4A3A)))
    ..save()
    ..clipPath(cloth);
  for (var x = door.left + 20; x < door.right; x += 34) {
    c.drawLine(
      Offset(x, door.top),
      Offset(x - 120 * open + 4 * sin(m.t + x), 600),
      _line(const Color(0x33200F0A), 9),
    );
  }
  for (final y in const [230.0, 250.0]) {
    c.drawLine(
      Offset(door.left, y),
      Offset(door.right, y),
      _line(const Color(0x99D9B47A), 5),
    );
  }
  c
    ..restore()
    ..drawRect(
      Offset.zero & filmSize,
      _fill(const Color(0xFF141B36).withValues(alpha: 0.68 * night)),
    );
  if (!lifted) {
    final flame = 0.85 + 0.08 * sin(m.t * 6);
    _lantern(c, const Offset(930, 270), flame, sin(m.t * 0.8) * 0.02);
  }
};
