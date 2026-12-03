part of 'film.dart';

// More scenes for the Companions' summaries.

// ── Places ────────────────────────────────────────────────────────────────

/// A ship crosses to Abyssinia, or back from it.
void sea(Canvas c, Moment m) {
  _sky(c, const Color(0xFF7FB8D6), const Color(0xFFFCE7BF));
  _hills(c, 372, 50, 0.7, const Color(0xFFB49C8E), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 370, 1280, 350), const [
    Color(0xFF6FB4C8),
    Color(0xFF2F6E8C),
  ]);
  void waves(double y, double h, Color color) {
    final path = Path()..moveTo(0, 720);
    for (var x = 0.0; x <= 1280; x += 16) {
      path.lineTo(x, y + h * sin(x / 70 + m.t * 1.4 + y));
    }
    c.drawPath(
      path
        ..lineTo(1280, 720)
        ..close(),
      _fill(color),
    );
  }

  waves(440, 6, const Color(0xFF5FA6BE));
  c
    ..save()
    ..translate(960 - 560 * m.share(0, 1), 520 + 7 * sin(m.t * 1.4))
    ..rotate(0.025 * sin(m.t * 1.1))
    ..drawLine(
      const Offset(0, -10),
      const Offset(0, -300),
      _line(const Color(0xFF6B4527), 12),
    )
    ..drawPath(
      Path()
        ..moveTo(60, -296)
        ..quadraticBezierTo(-130, -190, -170, -50)
        ..quadraticBezierTo(-30, -80, 60, -296),
      _fill(const Color(0xFFFBF1DC)),
    )
    ..drawPath(
      Path()
        ..moveTo(60, -296)
        ..lineTo(-170, -50),
      _line(const Color(0xFF8A6542), 8),
    )
    ..drawPath(
      Path()
        ..moveTo(-210, -50)
        ..quadraticBezierTo(0, -6, 220, -64)
        ..quadraticBezierTo(170, 50, 90, 56)
        ..lineTo(-110, 56)
        ..quadraticBezierTo(-180, 40, -210, -50),
      _fill(const Color(0xFF8A5A34)),
    )
    ..drawPath(
      Path()
        ..moveTo(-196, -14)
        ..quadraticBezierTo(0, 30, 200, -24),
      _line(const Color(0x55401F0A), 5),
    )
    ..restore();
  waves(540, 9, const Color(0xFF4A8FAA));
  waves(620, 11, const Color(0xFF2F6E8C));
}

/// The sun goes down behind the palms.
void sunset(Canvas c, Moment m) {
  final low = m.share(0, 1);
  _sky(
    c,
    Color.lerp(const Color(0xFF6C8FB8), const Color(0xFF26325A), low)!,
    Color.lerp(const Color(0xFFFBD08C), const Color(0xFFC77F63), low)!,
  );
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 260), m.t, 50, alpha: low);
  final sun = Offset(640, 330 + 130 * low);
  _glow(c, sun, 300, const Color(0xFFFFDF9A), 0.8);
  c.drawCircle(sun, 62, _fill(const Color(0xFFFFE6AC)));
  _hills(
    c,
    470,
    40,
    1.2,
    Color.lerp(const Color(0xFFB98566), const Color(0xFF5B4660), low)!,
    m,
    1,
  );
  _dune(
    c,
    480,
    14,
    0.3,
    Color.lerp(const Color(0xFFDDB27E), const Color(0xFF6D5366), low)!,
  );
  for (final (x, h) in const [
    (210.0, 250.0),
    (300.0, 190.0),
    (1060.0, 230.0),
  ]) {
    _palm(c, Offset(x, 510), h, sin(m.t * 0.9 + x) * 0.04);
  }
  _dune(
    c,
    580,
    12,
    2,
    Color.lerp(const Color(0xFFC79A68), const Color(0xFF4F3F56), low)!,
  );
}

/// The open sky at night, and a light in it.
void nightSky(Canvas c, Moment m) {
  _sky(c, const Color(0xFF0D1B3A), const Color(0xFF4D6A94));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 480), m.t, 170);
  _glow(
    c,
    const Offset(640, 90),
    560,
    const Color(0xFFFFEFC0),
    0.55 * m.share(0.15, 0.7),
  );
  _dune(c, 520, 24, 0.6, const Color(0xFF3F4468));
  _dune(c, 590, 14, 2.2, const Color(0xFF30345A));
}

/// The trench before Madinah, dug deeper; baskets of earth beside it.
void trench(Canvas c, Moment m) {
  _sky(c, const Color(0xFF8CB6CC), const Color(0xFFF6E2BE));
  for (final (x, h) in const [
    (120.0, 210.0),
    (240.0, 170.0),
    (1120.0, 200.0),
  ]) {
    _palm(c, Offset(x, 400), h, sin(m.t * 1.3 + x) * 0.05);
  }
  _gradient(c, const Rect.fromLTWH(0, 390, 1280, 330), const [
    Color(0xFFE2C28E),
    Color(0xFFC39C68),
  ]);
  final deep = 24 + 84 * m.share(0.05, 0.85);
  c
    ..drawPath(
      Path()
        ..moveTo(-10, 470)
        ..quadraticBezierTo(640, 440, 1290, 480)
        ..lineTo(1290, 480 + deep)
        ..quadraticBezierTo(640, 440 + deep, -10, 470 + deep)
        ..close(),
      _fill(const Color(0xFF6B4A30)),
    )
    ..drawPath(
      Path()
        ..moveTo(-10, 470)
        ..quadraticBezierTo(640, 440, 1290, 480)
        ..lineTo(1290, 480 + deep * 0.45)
        ..quadraticBezierTo(640, 440 + deep * 0.45, -10, 470 + deep * 0.45)
        ..close(),
      _fill(const Color(0xFF8F6A45)),
    );
  // The earth that came out of it.
  for (final (i, x) in const [300.0, 620.0, 960.0].indexed) {
    final heap = m.share(0.1 + i * 0.15, 0.5 + i * 0.15);
    c.drawPath(
      Path()
        ..moveTo(x - 110, 446)
        ..quadraticBezierTo(x, 446 - 130 * heap, x + 110, 446)
        ..close(),
      _fill(const Color(0xFFA97F52)),
    );
  }
  for (final x in const [420.0, 780.0]) {
    c
      ..save()
      ..translate(x, 622)
      ..drawOval(
        const Rect.fromLTRB(-58, -66, 58, -26),
        _fill(const Color(0xFF7A5636)),
      )
      ..drawPath(
        Path()
          ..moveTo(-60, -48)
          ..lineTo(60, -48)
          ..lineTo(42, 4)
          ..lineTo(-42, 4)
          ..close(),
        _fill(const Color(0xFFC89B5E)),
      )
      ..restore();
  }
  // A pick, at work.
  final swing = max(0, sin(m.t * 3)).toDouble();
  c
    ..save()
    ..translate(600, 630)
    ..rotate(-0.5 + 0.6 * swing)
    ..drawLine(
      Offset.zero,
      const Offset(0, -150),
      _line(const Color(0xFF7A5636), 12),
    )
    ..drawPath(
      Path()
        ..moveTo(-70, -126)
        ..quadraticBezierTo(0, -176, 70, -126),
      _line(const Color(0xFF6E7478), 15),
    )
    ..restore();
}

/// A house of two floors, at night. Feet pass on the upper floor, then keep
/// to its side; or the light moves from the lower floor to the upper.
Scene twoFloors({required bool moved}) => (c, m) {
  _sky(c, const Color(0xFF14284A), const Color(0xFF6D7BA0));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 300), m.t, 60);
  _crescent(c, const Offset(1080, 110), 32);
  for (final (x, h) in const [(170.0, 320.0), (1130.0, 280.0)]) {
    _palm(c, Offset(x, 600), h, sin(m.t + x) * 0.04);
  }
  _dune(c, 580, 8, 1, const Color(0xFF6E6480));
  final up = moved ? m.share(0.3, 0.75) : 0.0;
  const wall = Color(0xFF9B7F72);
  c
    ..drawRect(const Rect.fromLTRB(370, 150, 910, 600), _fill(wall))
    ..drawRect(
      const Rect.fromLTRB(356, 138, 924, 160),
      _fill(const Color(0xFF7E6560)),
    )
    ..drawRect(
      const Rect.fromLTRB(370, 366, 910, 384),
      _fill(const Color(0xFF6B4527)),
    );
  for (final (top, lit) in [(190.0, up), (414.0, 1 - up)]) {
    final opening = Rect.fromLTWH(410, top, 460, 150);
    c.drawRect(
      opening,
      _fill(Color.lerp(const Color(0xFF4F4258), const Color(0xFFF3C981), lit)!),
    );
    _glow(c, opening.center, 260, const Color(0xFFFFE0A0), 0.5 * lit);
  }
  if (!moved) {
    // Over the lower floor, then along the wall.
    _footprint(
      c,
      const Offset(850, 326),
      const Offset(640, 326),
      m.share(0.1, 0.45),
      const Color(0xFFB7A6B4),
      const [0],
    );
    _footprint(
      c,
      const Offset(640, 326),
      const Offset(440, 238),
      m.share(0.6, 0.9),
      const Color(0xFFB7A6B4),
      const [0],
    );
  }
};

/// Terraced green mountains, with tall houses on them.
void yemen(Canvas c, Moment m) {
  _sky(c, const Color(0xFF7FB8D6), const Color(0xFFF5E9C8));
  _hills(c, 360, 210, 1.1, const Color(0xFF8AA08E), m, 1);
  for (var i = 0; i < 7; i++) {
    _dune(
      c,
      380.0 + i * 46,
      26 - i * 2,
      0.9 + i * 0.16,
      i.isEven ? const Color(0xFF7E9E5C) : const Color(0xFF94B06B),
    );
  }
  for (final (x, y, h) in const [
    (250.0, 420.0, 150.0),
    (330.0, 432.0, 190.0),
    (412.0, 440.0, 130.0),
    (900.0, 400.0, 160.0),
    (978.0, 400.0, 120.0),
  ]) {
    c
      ..drawRect(
        Rect.fromLTWH(x, y - h, 68, h + 20),
        _fill(const Color(0xFFB07B54)),
      )
      ..drawRect(
        Rect.fromLTWH(x - 3, y - h - 8, 74, 10),
        _fill(const Color(0xFFF3E6CB)),
      );
    for (var w = y - h + 26; w < y - 6; w += 36) {
      c.drawRect(
        Rect.fromLTWH(x, w + 16, 68, 4),
        _fill(const Color(0xFFF3E6CB)),
      );
      for (final side in const [20.0, 48.0]) {
        _window(c, Offset(x + side, w), 0.8, 0);
      }
    }
  }
  // Clouds.
  for (var i = 0; i < 3; i++) {
    final x = (i * 460 + m.t * 14) % 1500 - 100;
    for (final (dx, r) in const [(0.0, 30.0), (36.0, 42.0), (80.0, 30.0)]) {
      c.drawCircle(
        Offset(x + dx, 110.0 + i * 34),
        r,
        _fill(const Color(0xAAFFFFFF)),
      );
    }
  }
}

/// A garden of palms, one growing after another.
void orchard(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _gradient(c, const Rect.fromLTWH(0, 430, 1280, 290), const [
    Color(0xFFB5BC78),
    Color(0xFF849A58),
  ]);
  for (final (i, (x, y, h)) in const [
    (640.0, 470.0, 220.0),
    (420.0, 470.0, 200.0),
    (860.0, 470.0, 210.0),
    (220.0, 500.0, 250.0),
    (1060.0, 500.0, 260.0),
    (530.0, 560.0, 320.0),
    (770.0, 560.0, 310.0),
    (330.0, 590.0, 330.0),
    (960.0, 590.0, 340.0),
  ].indexed) {
    final grown = m.share(0.02 + i * 0.08, 0.2 + i * 0.08);
    if (grown == 0) continue;
    c
      ..save()
      ..translate(x, y)
      ..scale(grown);
    _palm(c, Offset.zero, h, sin(m.t * 1.1 + x) * 0.04);
    for (final side in const [-20.0, 40.0]) {
      c.drawOval(
        Rect.fromCenter(
          center: Offset(side + 6, 44 - h),
          width: 28,
          height: 52,
        ),
        _fill(const Color(0xFF9A4F2B)),
      );
    }
    c.restore();
  }
}

/// Lamps scattered about the mosque come together in rows behind one.
void gathering(Canvas c, Moment m) {
  mosque(c, m);
  c.drawRect(Offset.zero & filmSize, _fill(const Color(0xC0101F42)));
  final random = Random(12);
  final together = m.share(0.3, 0.75);
  void light(Offset at, double size) {
    final flicker = 0.8 + 0.1 * sin(m.t * 5 + at.dx);
    _glow(c, at, 64 * size, const Color(0xFFFFD98A), flicker);
    c.drawCircle(at, 9 * size, _fill(const Color(0xFFFFF0C4)));
  }

  for (var i = 0; i < 18; i++) {
    final apart = Offset(
      190 + random.nextDouble() * 900,
      330 + random.nextDouble() * 240,
    );
    final row = Offset(240 + (i % 9) * 100, 480 + (i ~/ 9) * 80);
    light(Offset.lerp(apart, row, together)!, 1);
  }
  light(const Offset(640, 385), 1 + 0.6 * together);
}

// ── Signs ─────────────────────────────────────────────────────────────────

/// [count] lamps, lit one after another.
Scene lamps(int count) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1B4A3A),
    Color(0xFF0E2A22),
  ]);
  _border(c, dark: true);
  final rows = count > 5 ? 2 : 1;
  final inRow = (count / rows).ceil();
  final gap = min(240, 1080 / inRow);
  for (var i = 0; i < count; i++) {
    // From the right, as it is read.
    final at = Offset(
      640 + ((inRow - 1) / 2 - i % inRow) * gap,
      rows == 1 ? 350 : 240 + (i ~/ inRow) * 240,
    );
    final from = 0.05 + i * 0.6 / count;
    final on = m.share(from, from + 0.08);
    c
      ..save()
      ..translate(at.dx, at.dy)
      ..scale(rows == 1 ? 1.6 : 1);
    _lantern(c, Offset.zero, on * (0.92 + 0.08 * sin(m.t * 5 + i)), 0);
    if (on < 1) {
      c.drawPath(
        Path()
          ..moveTo(-20, -34)
          ..lineTo(20, -34)
          ..lineTo(32, 6)
          ..lineTo(20, 40)
          ..lineTo(-20, 40)
          ..lineTo(-32, 6)
          ..close(),
        _fill(const Color(0xFF2A4A3C).withValues(alpha: 0.85 * (1 - on))),
      );
    }
    c.restore();
  }
};

/// One name gives way to another.
Scene renamed(String from, String to) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFFFBF5E6),
    Color(0xFFE9DFC6),
  ]);
  _border(c);
  final change = m.share(0.4, 0.6);
  c.scale(1.6);
  _name(c, const Offset(400, 205), from, m.share(0.05, 0.15) * (1 - change));
  _name(c, const Offset(400, 205), to, change, gold: true);
};

// ── Things to look at ─────────────────────────────────────────────────────

/// A yellow banner in the wind.
void _banner(Canvas c, Moment m) {
  _shadow(c, 70);
  c.drawLine(
    Offset.zero,
    const Offset(0, -390),
    _line(const Color(0xFF7A5636), 13),
  );
  final cloth = Path()..moveTo(0, -380);
  double wind(double x) => 13 * (x / 260) * sin(x / 42 - m.t * 5);
  for (var x = 0.0; x <= 260; x += 13) {
    cloth.lineTo(x, -380 + wind(x));
  }
  for (var x = 260.0; x >= 0; x -= 13) {
    cloth.lineTo(x, -220 + wind(x));
  }
  c
    ..drawPath(cloth..close(), _fill(const Color(0xFFE9B93F)))
    ..drawPath(cloth, _line(const Color(0xFFB98A24), 4));
}

/// A cloak is spread out, then gathered in.
void _cloak(Canvas c, Moment m) {
  final open = m.share(0.2, 0.4) * (1 - 0.72 * m.share(0.7, 0.9));
  _shadow(c, 90 + 200 * open);
  _glow(
    c,
    const Offset(0, -50),
    300,
    const Color(0xFFFFEFC0),
    0.8 * m.share(0.45, 0.6),
  );
  final w = 90 + 210 * open;
  final h = 92 - 40 * open;
  c.drawPath(
    Path()
      ..moveTo(-w, 10)
      ..quadraticBezierTo(-w - 10, -h, -w * 0.72, -h)
      ..quadraticBezierTo(0, -h - 26 * (1 - open), w * 0.72, -h)
      ..quadraticBezierTo(w + 10, -h, w, 10)
      ..quadraticBezierTo(0, 30, -w, 10),
    _fill(const Color(0xFF7E8F78)),
  );
  for (final x in const [-0.5, 0.0, 0.5]) {
    c.drawLine(
      Offset(x * w * 1.3, -h + 10),
      Offset(x * w * 1.7, 8),
      _line(const Color(0x443A4A38), 7),
    );
  }
}

/// A dish of dates.
void _dates(Canvas c, Moment m) {
  _shadow(c, 170);
  for (final (row, count) in const [6, 5, 4, 2].indexed) {
    for (var i = 0; i < count; i++) {
      final at = Offset((i - (count - 1) / 2) * 44, -62.0 - row * 24);
      c
        ..save()
        ..translate(at.dx, at.dy)
        ..rotate((i + row).isEven ? 0.4 : -0.5)
        ..drawOval(
          const Rect.fromLTRB(-28, -15, 28, 15),
          _fill(i.isEven ? const Color(0xFF6B3A20) : const Color(0xFF854A28)),
        )
        ..drawOval(
          const Rect.fromLTRB(-16, -9, 4, -3),
          _fill(const Color(0x55FFE2C0)),
        )
        ..restore();
    }
  }
  c.drawPath(
    Path()
      ..moveTo(-172, -66)
      ..quadraticBezierTo(0, -30, 172, -66)
      ..quadraticBezierTo(120, 4, 60, 4)
      ..lineTo(-60, 4)
      ..quadraticBezierTo(-120, 4, -172, -66),
    _fill(const Color(0xFFB5764A)),
  );
}

/// A basket of palm leaves, woven row by row.
void _weaving(Canvas c, Moment m) {
  _shadow(c, 150);
  const rows = 8;
  for (var row = 0; row < rows; row++) {
    final done = m.share(0.05 + row * 0.1, 0.15 + row * 0.1);
    final w = 108.0 + row * 7;
    const strips = 12;
    for (var i = 0; i < strips * done; i++) {
      final x = -w + i * 2 * w / strips;
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, -22.0 - row * 22, 2 * w / strips - 2, 20),
          const Radius.circular(6),
        ),
        _fill(
          (i + row).isEven ? const Color(0xFFD9BD7C) : const Color(0xFFA9A862),
        ),
      );
    }
  }
  for (final (x, turn) in const [(-260.0, -0.3), (-230.0, 0.1), (250.0, 0.4)]) {
    c
      ..save()
      ..translate(x, 10)
      ..rotate(turn)
      ..drawPath(
        Path()
          ..moveTo(-80, 0)
          ..quadraticBezierTo(0, -24, 80, 0)
          ..quadraticBezierTo(0, 8, -80, 0),
        _fill(const Color(0xFF8FA060)),
      )
      ..restore();
  }
}

/// A shield, a spear and a sheathed sword, put by.
void _arms(Canvas c, Moment m) {
  _spear(c, const Offset(-190, 0), 300);
  c
    ..save()
    ..translate(200, -4)
    ..rotate(0.14)
    ..drawLine(
      Offset.zero,
      const Offset(0, -230),
      _line(const Color(0xFF5A3216), 24),
    )
    ..drawLine(
      const Offset(-34, -244),
      const Offset(34, -244),
      _line(const Color(0xFFD9BD7C), 13),
    )
    ..drawLine(
      const Offset(0, -250),
      const Offset(0, -296),
      _line(const Color(0xFF3B2A22), 15),
    )
    ..restore();
  _shield(c, m);
}

void _oneTent(Canvas c, Moment m) =>
    _tent(c, Offset.zero, 2, m.share(0.3, 0.6), 0, m.t);

/// A lamp in the dark.
void _lamp(Canvas c, Moment m) {
  final glow = m.share(0.1, 0.3) * (0.9 + 0.1 * sin(m.t * 5));
  _glow(c, const Offset(0, -80), 420, const Color(0xFFFFD27A), 0.6 * glow);
  c
    ..translate(0, -80)
    ..scale(1.7);
  _lantern(c, Offset.zero, glow, 0);
}

/// A prayer mat; the light on it moves as the morning passes.
void _prayerMat(Canvas c, Moment m) {
  c
    ..drawPath(
      Path()
        ..moveTo(-130, -66)
        ..lineTo(130, -66)
        ..lineTo(160, 30)
        ..lineTo(-160, 30)
        ..close(),
      _fill(const Color(0xFF2F6B58)),
    )
    ..drawPath(
      Path()
        ..moveTo(-112, -54)
        ..lineTo(112, -54)
        ..lineTo(136, 18)
        ..lineTo(-136, 18)
        ..close(),
      _line(const Color(0xFFE3C480), 4),
    );
  _glow(
    c,
    Offset(-200 + 400 * m.share(0, 1), -20),
    230,
    const Color(0xFFFFF3C4),
    0.75,
  );
}
