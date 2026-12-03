part of 'film.dart';

// Scenes for the Companions' summaries. Those of the family stories serve here
// too.

// ── Out of doors ──────────────────────────────────────────────────────────

/// Open sand under mountains, where [prop] is the only thing to look at.
Scene desert(Prop prop, {bool dawn = false}) => (c, m) {
  _sky(
    c,
    dawn ? const Color(0xFF4D5F94) : const Color(0xFF84BCD4),
    dawn ? const Color(0xFFF6B98C) : const Color(0xFFFCE7BF),
  );
  if (dawn) _stars(c, const Rect.fromLTWH(0, 0, 1280, 200), m.t, 30);
  _hills(
    c,
    430,
    170,
    0.5,
    dawn ? const Color(0xFF77596A) : const Color(0xFFB98566),
    m,
    1,
  );
  _hills(
    c,
    450,
    80,
    2.4,
    dawn ? const Color(0xFF8E6A6D) : const Color(0xFFCDA27C),
    m,
    1,
  );
  _dune(
    c,
    450,
    12,
    0.6,
    dawn ? const Color(0xFFBC9283) : const Color(0xFFEACF9F),
  );
  _dune(
    c,
    620,
    10,
    2,
    dawn ? const Color(0xFFA57F77) : const Color(0xFFDDBC88),
  );
  c
    ..save()
    ..translate(640, 575);
  prop(c, m);
  c.restore();
};

/// Footprints over the sand to the palms and houses of Madinah, or away from
/// them.
Scene road({bool away = false}) => (c, m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 400, 70, 1.6, const Color(0xFFC9A27A), m, 1);
  _dune(c, 420, 14, 0.2, const Color(0xFFEACF9F));
  for (final (x, w, h) in const [
    (90.0, 110.0, 70.0),
    (215.0, 90.0, 54.0),
    (320.0, 120.0, 80.0),
  ]) {
    _house(c, Rect.fromLTWH(x, 440 - h, w, h), doorAt: x + w * 0.4);
  }
  for (final (x, h) in const [
    (70.0, 170.0),
    (205.0, 200.0),
    (310.0, 160.0),
    (455.0, 190.0),
  ]) {
    _palm(c, Offset(x, 446), h, sin(m.t * 1.1 + x) * 0.04);
  }
  _dune(c, 520, 18, 1.4, const Color(0xFFE2C28E));
  const town = Offset(420, 478);
  const far = Offset(1240, 620);
  _walk(c, away ? town : far, away ? far : town, m.share(0.1, 0.85), 1.2);
};

/// The year without rain: cracked ground and a palm with nothing on it.
void drought(Canvas c, Moment m) {
  _sky(c, const Color(0xFFC9A978), const Color(0xFFF3DDB0));
  _glow(c, const Offset(900, 150), 300, const Color(0xFFFFF0B0), 0.9);
  c.drawCircle(const Offset(900, 150), 60, _fill(const Color(0xFFFFF4C6)));
  _hills(c, 410, 50, 1, const Color(0xFFC19A72), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 420, 1280, 300), const [
    Color(0xFFD8B584),
    Color(0xFFB88D5C),
  ]);
  // Cracks, wider near the eye.
  final random = Random(5);
  Offset knot(int row, int i) {
    final y = 430 + pow(row / 6, 1.6) * 300;
    return Offset(
      640 + (i - 6) * (70 + row * 34) + (random.nextDouble() - 0.5) * 50,
      y + (random.nextDouble() - 0.5) * row * 9,
    );
  }

  final knots = [
    for (var row = 0; row < 7; row++)
      [for (var i = 0; i < 13; i++) knot(row, i)],
  ];
  final shown = m.share(0, 0.5);
  for (var row = 0; row < 7; row++) {
    for (var i = 0; i < 13; i++) {
      final at = knots[row][i];
      final ends = [
        if (i < 12) knots[row][i + 1],
        if (row < 6 && (row + i).isEven) knots[row + 1][i],
      ];
      for (final end in ends) {
        c.drawLine(
          at,
          Offset.lerp(at, end, shown)!,
          _line(const Color(0x99734C2A), 1.5 + row * 0.9),
        );
      }
    }
  }
  // A bare palm.
  c.drawPath(
    Path()
      ..moveTo(330, 520)
      ..quadraticBezierTo(316, 400, 344, 270),
    _line(const Color(0xFF7A5C40), 22),
  );
  for (var i = 0; i < 5; i++) {
    final side = (i - 2) * 26.0;
    c.drawPath(
      Path()
        ..moveTo(344, 270)
        ..quadraticBezierTo(
          344 + side * 1.6,
          262,
          344 + side * 1.7,
          350 + 4 * sin(m.t * 1.3 + i),
        ),
      _line(const Color(0xFF9B7B4E), 9),
    );
  }
}

/// A town behind its wall among orchards, with a river by it.
void city(Canvas c, Moment m) {
  _sky(c, const Color(0xFF7FB8D6), const Color(0xFFFBE6C0));
  _hills(c, 360, 130, 0.9, const Color(0xFF9D8E86), m, 1);
  final random = Random(9);
  for (var x = 250.0; x < 1020; x += 58) {
    final h = 60.0 + random.nextInt(80);
    c.drawRect(
      Rect.fromLTWH(x, 400 - h, 60, h + 20),
      _fill(
        const [Color(0xFFE3CBA4), Color(0xFFD4B68A), Color(0xFFEBDAB9)][random
            .nextInt(3)],
      ),
    );
    _window(c, Offset(x + 30, 424 - h), 0.8, 0);
  }
  _gradient(c, const Rect.fromLTWH(0, 480, 1280, 240), const [
    Color(0xFFA9BC78),
    Color(0xFF7E9A5C),
  ]);
  // The wall, its towers and its gate.
  void wall(Rect r, Color color) {
    c.drawRect(r, _fill(color));
    for (var x = r.left; x < r.right - 6; x += 28) {
      c.drawRect(Rect.fromLTWH(x, r.top - 14, 16, 15), _fill(color));
    }
  }

  wall(const Rect.fromLTRB(170, 390, 1110, 510), const Color(0xFFC9A679));
  for (final x in const [150.0, 420.0, 750.0, 1030.0]) {
    wall(Rect.fromLTWH(x, 340, 100, 175), const Color(0xFFB99365));
  }
  c.drawPath(
    _arch(const Rect.fromLTRB(588, 412, 682, 510)),
    _fill(
      Color.lerp(
        const Color(0xFF6B4527),
        const Color(0xFFFFE0A0),
        m.share(0.2, 0.6),
      )!,
    ),
  );
  // The river.
  c.drawPath(
    Path()
      ..moveTo(0, 590)
      ..quadraticBezierTo(400, 540, 760, 600)
      ..quadraticBezierTo(1040, 640, 1280, 590)
      ..lineTo(1280, 650)
      ..quadraticBezierTo(1040, 700, 760, 660)
      ..quadraticBezierTo(400, 610, 0, 660)
      ..close(),
    _fill(const Color(0xFF6FB0C9)),
  );
  for (var i = 0; i < 9; i++) {
    final x = (i * 160 + m.t * 26) % 1400 - 60;
    c.drawLine(
      Offset(x, 604 + 22 * sin(x / 210)),
      Offset(x + 46, 604 + 22 * sin((x + 46) / 210)),
      _line(const Color(0x88FFFFFF), 4),
    );
  }
  for (final x in const [60.0, 210.0, 330.0, 900.0, 1010.0, 1190.0]) {
    final sway = 3 * sin(m.t * 1.4 + x);
    c
      ..drawLine(
        Offset(x, 566),
        Offset(x, 520),
        _line(const Color(0xFF7A5636), 9),
      )
      ..drawCircle(Offset(x + sway, 496), 38, _fill(const Color(0xFF55803F)))
      ..drawCircle(
        Offset(x - 12 + sway, 484),
        20,
        _fill(const Color(0xFF6E9B50)),
      );
  }
}

/// The shelter of Bani Sa'idah: a roof on posts, with mats under it.
void shelter(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  for (final (x, h) in const [(130.0, 300.0), (1150.0, 330.0)]) {
    _palm(c, Offset(x, 480), h, sin(m.t * 1.1 + x) * 0.04);
  }
  _gradient(c, const Rect.fromLTWH(0, 460, 1280, 260), const [
    Color(0xFFEACF9F),
    Color(0xFFCFAC78),
  ]);
  c.drawPath(
    Path()
      ..moveTo(270, 480)
      ..lineTo(1010, 480)
      ..lineTo(1080, 600)
      ..lineTo(200, 600)
      ..close(),
    _fill(const Color(0x33402510)),
  );
  for (final (x, color) in const [
    (330.0, Color(0xFF8C5A4A)),
    (550.0, Color(0xFF5E7F68)),
    (770.0, Color(0xFF8C7A4A)),
  ]) {
    c.drawPath(
      Path()
        ..moveTo(x + 14, 510)
        ..lineTo(x + 166, 510)
        ..lineTo(x + 180, 576)
        ..lineTo(x, 576)
        ..close(),
      _fill(color),
    );
  }
  for (final x in const [250.0, 1010.0]) {
    c.drawRect(Rect.fromLTWH(x, 270, 22, 320), _fill(const Color(0xFF7A5636)));
  }
  c.drawPath(
    Path()
      ..moveTo(250, 220)
      ..lineTo(1030, 220)
      ..lineTo(1090, 290)
      ..lineTo(190, 290)
      ..close(),
    _fill(const Color(0xFFA47C4E)),
  );
  for (var x = 206.0; x < 1080; x += 22) {
    c.drawLine(
      Offset(x, 290),
      Offset(x + 3 * sin(m.t * 1.6 + x / 60), 310 + 8 * sin(x).abs()),
      _line(const Color(0xFF8D683E), 12),
    );
  }
  // The three mats are lit as one.
  _glow(
    c,
    const Offset(640, 540),
    420,
    const Color(0xFFFFE9AE),
    0.7 * m.share(0.5, 0.95),
  );
}

/// A lane at night: one comes to keep watch by a door.
void nightWatch(Canvas c, Moment m) {
  lane()(c, m);
  c.drawRect(Offset.zero & filmSize, _fill(const Color(0xB3101F42)));
  _stars(c, const Rect.fromLTWH(260, 0, 760, 180), m.t, 50);
  _crescent(c, const Offset(420, 110), 34);
  _glow(c, const Offset(1150, 470), 190, const Color(0xFFFFD98A), 0.55);
  c.drawRect(
    const Rect.fromLTRB(1111, 420, 1189, 560),
    _fill(const Color(0xFFE9B868)),
  );
  _footprint(
    c,
    const Offset(330, 630),
    const Offset(1040, 590),
    m.share(0.2, 0.6),
    const Color(0xFF8D86A0),
    const [0],
  );
  // His spear and shield stay by the door.
  final here = m.share(0.6, 0.7);
  if (here == 0) return;
  c
    ..save()
    ..translate(1062, 590)
    ..scale(0.62 * here);
  _spear(c, const Offset(26, 0), 320);
  _shield(c, m);
  c.restore();
}

/// Ten lamps, lit one after another.
void tenLamps(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1B4A3A),
    Color(0xFF0E2A22),
  ]);
  _border(c, dark: true);
  for (var i = 0; i < 10; i++) {
    // From the right, as it is read.
    final at = Offset(1120 - (i % 5) * 240, i < 5 ? 240 : 480);
    final on = m.share(0.05 + i * 0.06, 0.13 + i * 0.06);
    c
      ..save()
      ..translate(at.dx, at.dy);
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
}

// ── Things to look at ─────────────────────────────────────────────────────

void _spear(Canvas c, Offset foot, double h) {
  final top = foot - Offset(0, h);
  c
    ..drawLine(foot, top, _line(const Color(0xFF7A5636), 9))
    ..drawPath(
      Path()
        ..moveTo(top.dx, top.dy - 46)
        ..lineTo(top.dx + 14, top.dy - 6)
        ..lineTo(top.dx, top.dy + 8)
        ..lineTo(top.dx - 14, top.dy - 6)
        ..close(),
      _fill(const Color(0xFFC9CED2)),
    );
}

/// A round shield, marked by blows.
void _shield(Canvas c, Moment m) {
  const at = Offset(0, -110);
  _shadow(c, 110);
  c
    ..drawCircle(at, 112, _fill(const Color(0xFF6B4020)))
    ..drawCircle(at, 98, _fill(const Color(0xFFA8703F)))
    ..drawCircle(at, 62, _line(const Color(0xFF7D4D27), 5))
    ..drawCircle(at, 24, _fill(const Color(0xFFD9BD7C)));
  for (final (x, y, w) in const [
    (-62.0, -150.0, 44.0),
    (34.0, -172.0, 36.0),
    (22.0, -62.0, 50.0),
  ]) {
    c.drawLine(
      Offset(x, y),
      Offset(x + w, y + w * 0.55),
      _line(const Color(0xFF4A2A13), 6),
    );
  }
}

void _arrow(Canvas c, Offset tip, double angle) {
  c
    ..save()
    ..translate(tip.dx, tip.dy)
    ..rotate(angle)
    ..drawLine(
      Offset.zero,
      const Offset(-150, 0),
      _line(const Color(0xFF7A5636), 6),
    )
    ..drawPath(
      Path()
        ..moveTo(8, 0)
        ..lineTo(-18, -9)
        ..lineTo(-18, 9)
        ..close(),
      _fill(const Color(0xFF6E7478)),
    );
  for (final side in const [-1.0, 1.0]) {
    c.drawPath(
      Path()
        ..moveTo(-112, 0)
        ..lineTo(-130, 15 * side)
        ..lineTo(-158, 15 * side)
        ..lineTo(-146, 0)
        ..close(),
      _fill(const Color(0xFFF3EBDA)),
    );
  }
  c.restore();
}

/// Arrows come down around a shield that stays where it is.
void _underArrows(Canvas c, Moment m) {
  _shield(c, m);
  for (final (i, x) in const [-300.0, 250.0, -190.0, 370.0].indexed) {
    final fall = m.share(0.1 + i * 0.13, 0.2 + i * 0.13);
    if (fall == 0) continue;
    final tip = Offset(x, 20.0 + (i.isEven ? 12 : 0));
    _arrow(c, tip + const Offset(-420, -560) * (1 - fall), 0.95);
  }
}

/// A bow, and the first arrow from it.
void _firstArrow(Canvas c, Moment m) {
  _shadow(c, 120);
  final pull = m.share(0.1, 0.4);
  final off = m.share(0.42, 0.6);
  final string = -52 - 70 * pull * (off > 0 ? 0 : 1);
  c
    ..save()
    ..translate(-60, -150)
    ..drawPath(
      Path()
        ..moveTo(-52, -160)
        ..quadraticBezierTo(70, -90, 54, 0)
        ..quadraticBezierTo(70, 90, -52, 160),
      _line(const Color(0xFF7A4A26), 15),
    )
    ..drawPath(
      Path()
        ..moveTo(-52, -160)
        ..lineTo(string, 0)
        ..lineTo(-52, 160),
      _line(const Color(0xFFF3EBDA), 4),
    );
  _arrow(c, Offset(string + 150 + 1100 * off, -120 * off), -0.06 * off);
  c.restore();
}

/// A turban of yellow cloth by a shield.
void _yellowTurban(Canvas c, Moment m) {
  c.translate(150, 0);
  _spear(c, const Offset(90, 0), 330);
  _shield(c, m);
  c.translate(-330, 0);
  _shadow(c, 120);
  for (final (i, w) in const [112.0, 100.0, 78.0].indexed) {
    c
      ..drawOval(
        Rect.fromCenter(
          center: Offset(0, -34.0 - i * 34),
          width: w * 2,
          height: 66,
        ),
        _fill(i.isEven ? const Color(0xFFE9B93F) : const Color(0xFFF3CB5E)),
      )
      ..drawArc(
        Rect.fromCenter(
          center: Offset(0, -46.0 - i * 34),
          width: w * 1.7,
          height: 50,
        ),
        0.3,
        2.4,
        false,
        _line(const Color(0x66905F14), 5),
      );
  }
  c.drawPath(
    Path()
      ..moveTo(88, -50)
      ..quadraticBezierTo(150, -40, 138 + 5 * sin(m.t * 2), 14)
      ..lineTo(106 + 5 * sin(m.t * 2), 14)
      ..quadraticBezierTo(112, -24, 70, -30)
      ..close(),
    _fill(const Color(0xFFE9B93F)),
  );
}

/// Sheets written one after another.
void _sheets(Canvas c, Moment m) {
  _shadow(c, 240);
  for (final (i, x) in const [190.0, 0.0, -190.0].indexed) {
    final on = m.share(0.05 + i * 0.22, 0.15 + i * 0.22);
    if (on == 0) continue;
    c
      ..save()
      ..translate(x, -100)
      ..rotate(x * 0.0005)
      ..scale(on)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(-82, -110, 82, 104),
          const Radius.circular(8),
        ),
        _fill(const Color(0xFFFBF0D3)),
      );
    for (var line = 0; line < 6; line++) {
      final written = m.share(
        0.12 + i * 0.22 + line * 0.03,
        0.17 + i * 0.22 + line * 0.03,
      );
      if (written == 0) continue;
      c.drawLine(
        Offset(60, -78.0 + line * 30),
        Offset(60 - 120 * written, -78.0 + line * 30),
        _line(const Color(0x99604A2E), 6),
      );
    }
    c.restore();
  }
}

/// One sheet, agreed by two: written from both sides.
void _agreement(Canvas c, Moment m) {
  _shadow(c, 190);
  c.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTRB(-190, -230, 190, 0),
      const Radius.circular(8),
    ),
    _fill(const Color(0xFFFBF0D3)),
  );
  for (var line = 0; line < 5; line++) {
    final written = m.share(0.1 + line * 0.1, 0.2 + line * 0.1);
    for (final side in const [1.0, -1.0]) {
      if (written == 0) continue;
      c.drawLine(
        Offset(side * 160, -192.0 + line * 34),
        Offset(side * (160 - 132 * written), -192.0 + line * 34),
        _line(side > 0 ? const Color(0xFF1F5A46) : const Color(0xFF8C3B33), 7),
      );
    }
  }
}

/// Care for one who is ill: water, food and a lamp through the night.
void _care(Canvas c, Moment m) {
  final glow = 0.9 + 0.1 * sin(m.t * 5);
  _glow(c, const Offset(150, -110), 330, const Color(0xFFFFD27A), 0.55 * glow);
  c
    ..save()
    ..translate(150, -48);
  _lantern(c, Offset.zero, glow, 0);
  c
    ..restore()
    ..save()
    ..translate(-170, 0);
  _jar(c, Offset.zero, const Color(0xFFB5653F));
  c
    ..restore()
    ..save()
    ..translate(-20, 0)
    ..scale(0.62);
  _cup(c, 1);
  c.restore();
  // Steam, or just the warmth of it.
  for (var i = 0; i < 3; i++) {
    final life = (m.t * 0.3 + i / 3) % 1;
    c.drawPath(
      Path()
        ..moveTo(-40.0 + i * 20, -84 - 70 * life)
        ..relativeQuadraticBezierTo(10, -12, 0, -24)
        ..relativeQuadraticBezierTo(-10, -12, 0, -24),
      _line(Colors.white.withValues(alpha: 0.4 * sin(pi * life)), 4),
    );
  }
}

/// A folded garment; the patch is sewn on it stitch by stitch.
void _patched(Canvas c, Moment m) {
  _shadow(c, 200);
  for (final (i, color) in const [
    Color(0xFFB9AE98),
    Color(0xFFD8CDB4),
    Color(0xFFC9BDA3),
  ].indexed) {
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(-190.0 + i * 4, -60.0 - i * 54, 190.0 - i * 4, -i * 54.0),
        const Radius.circular(22),
      ),
      _fill(color),
    );
  }
  final on = m.share(0.1, 0.25);
  if (on == 0) return;
  c
    ..save()
    ..translate(30, -84)
    ..rotate(-0.08)
    ..scale(on)
    ..drawRect(
      const Rect.fromLTRB(-66, -54, 66, 54),
      _fill(const Color(0xFF7E8F78)),
    );
  final edge = (Path()..addRect(const Rect.fromLTRB(-58, -46, 58, 46)))
      .computeMetrics()
      .first;
  for (var d = 0.0; d < edge.length * m.share(0.25, 0.85); d += 22) {
    c.drawPath(edge.extractPath(d, d + 12), _line(const Color(0xFFF6EED9), 5));
  }
  c.restore();
}

/// Coins go out to every side until none are left.
void _given(Canvas c, Moment m) {
  _shadow(c, 170 * (1 - m.share(0.3, 0.9)) + 1);
  var i = 0;
  for (var row = 0; row < 5; row++) {
    for (var n = 0; n < 6 - row; n++, i++) {
      // The top of the heap goes first.
      final from = 0.12 + (19 - i) * 0.036;
      final gone = m.share(from, from + 0.12);
      if (gone == 1) continue;
      final side = i.isEven ? 1.0 : -1.0;
      final at =
          Offset((n - (5 - row) / 2) * 44, -14.0 - row * 21) +
          Offset(side * 560 * gone, -130 * sin(pi * gone) + 30 * gone);
      c
        ..drawOval(
          Rect.fromCenter(
            center: at + const Offset(0, 7),
            width: 50,
            height: 25,
          ),
          _fill(const Color(0xFFA97C2C)),
        )
        ..drawOval(
          Rect.fromCenter(center: at, width: 50, height: 25),
          _fill(const Color(0xFFF0C55E)),
        );
    }
  }
}

/// Two bracelets of gold.
void _bracelets(Canvas c, Moment m) {
  _shadow(c, 200);
  _glow(c, const Offset(0, -80), 300, const Color(0xFFFFE9A8), 0.6);
  // One leans on the other.
  for (final (x, y) in const [(62.0, -104.0), (-62.0, -76.0)]) {
    final ring = Rect.fromCenter(center: Offset(x, y), width: 170, height: 156);
    c
      ..drawOval(ring, _line(const Color(0xFFA97C2C), 34))
      ..drawOval(ring, _line(const Color(0xFFF0C55E), 24));
    for (var i = 0; i < 8; i++) {
      final angle = i * pi / 4;
      c.drawCircle(
        Offset(x + 85 * cos(angle), y + 78 * sin(angle)),
        7,
        _fill(i.isEven ? const Color(0xFFB5403B) : const Color(0xFF2F6B58)),
      );
    }
    final spark = max(0, sin(m.t * 1.7 + x)).toDouble();
    _star(c, Offset(x + 52, y - 58), 13 * spark, const Color(0xFFFFFBE8));
  }
}

/// Mats laid in rows, the first with one mat before it.
void _rows(Canvas c, Moment m) {
  void mat(double x, double y, double on) {
    if (on == 0) return;
    c.drawPath(
      Path()
        ..moveTo(x - 46, y - 40)
        ..lineTo(x - 46 + 92 * on, y - 40)
        ..lineTo(x - 54 + 108 * on, y)
        ..lineTo(x - 54, y)
        ..close(),
      _fill(const Color(0xFF2F6B58)),
    );
  }

  mat(0, -80, m.share(0.05, 0.15));
  for (var row = 0; row < 2; row++) {
    for (var i = 0; i < 7; i++) {
      final from = 0.2 + row * 0.22 + i * 0.03;
      mat((i - 3) * 126, -20.0 + row * 56, m.share(from, from + 0.1));
    }
  }
}

void _nothing(Canvas c, Moment m) {}
