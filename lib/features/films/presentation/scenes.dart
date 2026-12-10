part of 'film.dart';

/// The title, with nobody in it.
Scene title(String name) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1B4A3A),
    Color(0xFF12352A),
  ]);
  _border(c, dark: true);
  final glow = 0.9 + 0.1 * sin(m.t * 5);
  _lantern(c, const Offset(250, 160), glow, sin(m.t) * 0.04);
  _lantern(c, const Offset(1030, 160), glow, sin(m.t + 1) * 0.04);
  _text(
    c,
    name,
    const Offset(640, 300),
    104,
    const Color(0xFFE9CF95),
    bold: true,
  );
};

/// Evening in a home of today. [says] is asked or said by the girl; the
/// grandfather is there only when he is being spoken to.
Scene home({String? says, bool grandfather = true}) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF5E8C7B),
    Color(0xFF3C6A5A),
  ]);
  // Window on the city.
  const frame = Rect.fromLTWH(455, 60, 370, 270);
  c
    ..drawRect(frame.inflate(12), _fill(const Color(0xFFF3EBDA)))
    ..save()
    ..clipRect(frame);
  _gradient(c, frame, const [Color(0xFF14284A), Color(0xFF47688F)]);
  _stars(c, frame.deflate(14), m.t, 26);
  _crescent(c, const Offset(765, 112), 24);
  final random = Random(3);
  for (var x = frame.left - 10; x < frame.right; x += 62) {
    final top = 190 + random.nextDouble() * 70;
    c.drawRect(Rect.fromLTWH(x, top, 58, 200), _fill(const Color(0xFF12233D)));
    for (var y = top + 12; y < 330; y += 24) {
      for (var i = 0; i < 3; i++) {
        if (random.nextDouble() < 0.55) {
          c.drawRect(
            Rect.fromLTWH(x + 8 + i * 16, y, 9, 12),
            _fill(const Color(0xBBF2CE7E)),
          );
        }
      }
    }
  }
  c
    ..restore()
    ..drawRect(
      Rect.fromLTWH(frame.center.dx - 4, 60, 8, 270),
      _fill(const Color(0xFFF3EBDA)),
    );
  // Bookshelf.
  for (final y in const [150.0, 260.0]) {
    var x = 72.0;
    final books = Random(y.toInt());
    while (x < 300) {
      final w = 14.0 + books.nextInt(14);
      final h = 52.0 + books.nextInt(26);
      c.drawRect(
        Rect.fromLTWH(x, y - h, w - 2, h),
        _fill(
          const [
            Color(0xFFC96F5C),
            Color(0xFFE3C480),
            Color(0xFF2F5D7C),
            Color(0xFFF3EBDA),
            Color(0xFF8C5A3C),
          ][books.nextInt(5)],
        ),
      );
      x += w;
    }
    c.drawRect(Rect.fromLTWH(56, y, 262, 10), _fill(const Color(0xFF8A6A49)));
  }
  // Floor lamp.
  final glow = 0.96 + 0.04 * sin(m.t * 3);
  c
    ..drawCircle(
      const Offset(1100, 190),
      260,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                const Color(0xFFFFE0A0).withValues(alpha: 0.65 * glow),
                const Color(0x00FFE0A0),
              ],
            ).createShader(
              Rect.fromCircle(center: const Offset(1100, 190), radius: 260),
            ),
    )
    ..drawLine(
      const Offset(1100, 200),
      const Offset(1100, 540),
      _line(const Color(0xFF6B4527), 9),
    )
    ..drawPath(
      Path()
        ..moveTo(1062, 130)
        ..lineTo(1138, 130)
        ..lineTo(1172, 222)
        ..lineTo(1028, 222)
        ..close(),
      _fill(const Color(0xFFFFE6B3)),
    );
  // Floor, sofa and rug.
  _gradient(c, const Rect.fromLTWH(0, 505, 1280, 215), const [
    Color(0xFFB98F63),
    Color(0xFF8C6743),
  ]);
  RRect soft(double l, double t, double r, double b, double radius) =>
      RRect.fromRectAndRadius(
        Rect.fromLTRB(l, t, r, b),
        Radius.circular(radius),
      );
  c
    ..drawRRect(soft(330, 345, 950, 540, 44), _fill(const Color(0xFF2F5D7C)))
    ..drawRRect(soft(285, 415, 375, 560, 36), _fill(const Color(0xFF274E69)))
    ..drawRRect(soft(905, 415, 995, 560, 36), _fill(const Color(0xFF274E69)))
    ..drawRRect(soft(365, 468, 915, 556, 24), _fill(const Color(0xFF3A6C8E)));
  _rug(c);
  final breath = sin(m.t * 1.7);
  final apart = grandfather ? 297.0 : 150.0;
  _child(
    c,
    Offset(640 - apart, 606),
    m,
    girl: true,
    look: 1,
    breath: breath,
    blinkAt: 0.6,
  );
  _child(
    c,
    Offset(640 + apart, 606),
    m,
    girl: false,
    look: -1,
    breath: -breath,
    blinkAt: 2.1,
  );
  if (grandfather) _grandfather(c, const Offset(640, 606), m, breath: breath);
  if (says != null) _bubble(c, says, m.ease(0.5, 1));
};

/// Two branches that meet in one forefather.
Scene tree({
  required String root,
  required String right,
  required String left,
}) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFFFBF5E6),
    Color(0xFFE9DFC6),
  ]);
  _border(c);
  const top = Offset(640, 215);
  const rightEnd = Offset(960, 500);
  const leftEnd = Offset(320, 500);
  for (final (end, from, to) in [(rightEnd, 0.6, 5.0), (leftEnd, 3.5, 8.0)]) {
    final path = Path()
      ..moveTo(end.dx, end.dy)
      ..cubicTo(end.dx, 350, top.dx, 400, top.dx, top.dy);
    final metric = path.computeMetrics().first;
    final grown = m.ease(from, to) * metric.length;
    c.drawPath(
      metric.extractPath(0, grown),
      _line(const Color(0xFF7A5A3A), 13),
    );
    for (var d = 34.0, i = 0; d < grown; d += 31, i++) {
      final at = metric.getTangentForOffset(d)!;
      final side = i.isEven ? 1.0 : -1.0;
      final size = ((grown - d) / 60).clamp(0.0, 1.0);
      c
        ..save()
        ..translate(at.position.dx, at.position.dy)
        ..rotate(-at.angle + side * (0.9 + 0.08 * sin(m.t * 2 + i)))
        ..scale(size);
      c
        ..drawPath(
          Path()
            ..moveTo(0, 0)
            ..quadraticBezierTo(20, -15, 42, 0)
            ..quadraticBezierTo(20, 15, 0, 0),
          _fill(i % 3 == 0 ? const Color(0xFF6E9B6F) : const Color(0xFF3F7A5C)),
        )
        ..restore();
    }
  }
  _name(c, rightEnd, right, m.ease(0.2, 0.9));
  _name(c, leftEnd, left, m.ease(3.1, 3.8));
  _name(c, top, root, m.ease(7, 7.8), gold: true);
};

/// Makkah before dawn: one window lights, then the others.
void makkah(Canvas c, Moment m) {
  final day = m.ease(1, m.length);
  _sky(
    c,
    Color.lerp(const Color(0xFF1B2A4C), const Color(0xFF7FB3CF), day)!,
    Color.lerp(const Color(0xFFC07F62), const Color(0xFFFBD9A0), day)!,
  );
  _stars(
    c,
    const Rect.fromLTWH(0, 0, 1280, 260),
    m.t,
    60,
    alpha: 1 - m.ease(1, 4.5),
  );
  final sun = Offset(930, 470 - 190 * day);
  c
    ..drawCircle(
      sun,
      240,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xAAFFE7A8), Color(0x00FFE7A8)],
        ).createShader(Rect.fromCircle(center: sun, radius: 240)),
    )
    ..drawCircle(sun, 46, _fill(const Color(0xFFFFEDBD)));
  _hills(c, 370, 80, 0.4, const Color(0xFF8E7467), m, day);
  _hills(c, 440, 60, 2.1, const Color(0xFF77594A), m, day);
  // The valley, then houses in two rows around the Ka'bah.
  _gradient(c, const Rect.fromLTWH(0, 470, 1280, 250), [
    Color.lerp(const Color(0xFF4C3B38), const Color(0xFFDDBE90), day)!,
    Color.lerp(const Color(0xFF3A2C2C), const Color(0xFFC6A273), day)!,
  ]);
  final random = Random(4);
  for (final (y, scale) in [(492.0, 0.8), (560.0, 1.05)]) {
    for (var x = -20.0; x < 1300; x += 92 * scale) {
      final w = (70 + random.nextInt(26)) * scale;
      final h = (54 + random.nextInt(48)) * scale;
      final clear = (x + w / 2 - 640).abs() < 165;
      final lit = random.nextDouble() * 4 + 2;
      if (clear) continue;
      final wall = Color.lerp(
        const Color(0xFF4B3A3B),
        const Color(0xFFD8B68A),
        0.25 + 0.75 * day,
      )!;
      c
        ..drawRect(Rect.fromLTWH(x, y - h, w, h + 22), _fill(wall))
        ..drawRect(
          Rect.fromLTWH(x + w * 0.7, y - h, w * 0.3, h + 22),
          _fill(const Color(0x22000000)),
        );
      final on = x > 780 && x < 870 && y < 550 ? 0.4 : lit;
      _window(
        c,
        Offset(x + w * 0.36, y - h * 0.55),
        scale,
        m.ease(on, on + 0.5),
      );
    }
  }
  _kaabah(c);
  // Birds.
  for (var i = 0; i < 6; i++) {
    final at = Offset(
      250 + i * 46 + m.t * 42,
      220 + 26 * sin(i * 2.0) - m.t * 5,
    );
    final wing = 9 * sin(m.t * 9 + i);
    c.drawPath(
      Path()
        ..moveTo(at.dx - 16, at.dy - wing)
        ..quadraticBezierTo(at.dx - 6, at.dy - 5, at.dx, at.dy)
        ..quadraticBezierTo(at.dx + 6, at.dy - 5, at.dx + 16, at.dy - wing),
      _line(const Color(0xFF3B2F33).withValues(alpha: 0.8 * day), 3),
    );
  }
}

/// The Ka'bah, as a plain covered cube.
void _kaabah(Canvas c) {
  final side = Path()
    ..moveTo(700, 432)
    ..lineTo(742, 442)
    ..lineTo(742, 588)
    ..lineTo(700, 600)
    ..close();
  c
    ..drawOval(
      const Rect.fromLTRB(500, 576, 800, 614),
      _fill(const Color(0x33000000)),
    )
    ..drawRect(
      const Rect.fromLTRB(556, 432, 700, 600),
      _fill(const Color(0xFF2E2925)),
    )
    ..drawPath(side, _fill(const Color(0xFF1B1815)));
  for (var x = 574.0; x < 700; x += 18) {
    c.drawLine(
      Offset(x, 440),
      Offset(x, 596),
      _line(const Color(0x14FFFFFF), 2),
    );
  }
}

/// Footprints to the cave, three nights, and footprints on from it.
void cave(Canvas c, Moment m) {
  // 0 by day, 1 at night: dusk at 4.6 s, then three nights, then dawn.
  const from = 4.4;
  final to = m.length - 1.8;
  final span = (to - from) / 3;
  final at = m.t - from;
  final night = m.t < from || m.t > to
      ? 0.0
      : pow(sin(pi * ((at % span) / span)), 0.6).toDouble();
  _sky(
    c,
    Color.lerp(const Color(0xFF86B9D3), const Color(0xFF101F42), night)!,
    Color.lerp(const Color(0xFFFCE3B4), const Color(0xFF41527E), night)!,
  );
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 330), m.t, 90, alpha: night);
  if (night > 0) {
    final p = (at % span) / span;
    _crescent(
      c,
      Offset(1180 - 1080 * p, 230 - 150 * sin(pi * p)),
      32,
      alpha: night,
    );
  }
  _thawr(c, night);
  // Footprints come from the right (Makkah) and later go on to the left.
  final sand = _sand(night);
  _footprints(
    c,
    const Offset(1262, 600),
    const Offset(720, 578),
    m.ease(0.3, 4.4),
    sand,
  );
  _footprints(
    c,
    const Offset(640, 580),
    const Offset(20, 604),
    m.ease(to, m.length + 0.4),
    sand,
  );
  // One crescent for each night that has passed.
  for (var i = 0; i < 3; i++) {
    final on = m.ease(from + span * i + span * 0.4, from + span * i + span);
    if (on > 0) _crescent(c, Offset(1130 + i * 46, 60), 14, alpha: on);
  }
}

/// Mount Thawr with its cave; [night] is 0 by day and 1 in the dark.
void _thawr(Canvas c, double night) {
  Color lit(int day, int dark) => Color.lerp(Color(day), Color(dark), night)!;
  _dune(c, 470, 46, 1.3, lit(0xFFE5C28E, 0xFF4A4A68));
  // Mountains behind, then Thawr.
  void ridge(List<Offset> tops, Color color) {
    final path = Path()..moveTo(tops.first.dx, 640);
    for (final top in tops) {
      path.lineTo(top.dx, top.dy);
    }
    c.drawPath(
      path
        ..lineTo(tops.last.dx, 640)
        ..close(),
      _fill(color),
    );
  }

  ridge(const [
    Offset(-20, 430),
    Offset(70, 366),
    Offset(130, 384),
    Offset(215, 300),
    Offset(290, 350),
    Offset(350, 332),
    Offset(450, 430),
    Offset(560, 470),
  ], lit(0xFFCBA681, 0xFF454568));
  ridge(const [
    Offset(820, 470),
    Offset(930, 372),
    Offset(1000, 392),
    Offset(1085, 318),
    Offset(1160, 372),
    Offset(1215, 350),
    Offset(1300, 430),
  ], lit(0xFFCBA681, 0xFF454568));
  ridge(const [
    Offset(250, 600),
    Offset(330, 520),
    Offset(385, 500),
    Offset(440, 420),
    Offset(492, 404),
    Offset(535, 318),
    Offset(580, 296),
    Offset(622, 222),
    Offset(668, 206),
    Offset(700, 226),
    Offset(742, 216),
    Offset(790, 290),
    Offset(846, 318),
    Offset(880, 396),
    Offset(940, 430),
    Offset(985, 506),
    Offset(1060, 540),
    Offset(1110, 600),
  ], lit(0xFFA9805A, 0xFF3A3553));
  // Its shaded faces.
  for (final face in const [
    [
      Offset(742, 216),
      Offset(790, 290),
      Offset(846, 318),
      Offset(880, 396),
      Offset(940, 430),
      Offset(985, 506),
      Offset(1060, 540),
      Offset(1110, 640),
      Offset(850, 640),
      Offset(800, 470),
      Offset(760, 380),
    ],
    [
      Offset(535, 318),
      Offset(580, 296),
      Offset(560, 400),
      Offset(500, 520),
      Offset(470, 640),
      Offset(400, 640),
      Offset(470, 500),
    ],
    [Offset(622, 222), Offset(668, 206), Offset(652, 290), Offset(610, 350)],
  ]) {
    c.drawPath(Path()..addPolygon(face, true), _fill(const Color(0x241B1020)));
  }
  // The cave, with a little light in it at night.
  final mouth = Path()
    ..moveTo(628, 468)
    ..quadraticBezierTo(626, 396, 678, 390)
    ..quadraticBezierTo(738, 396, 736, 468)
    ..close();
  c
    ..drawPath(mouth, _fill(const Color(0xFF2A1C1E)))
    ..drawPath(
      mouth,
      Paint()
        ..shader =
            RadialGradient(
              colors: [
                const Color(0xFFFFC766).withValues(alpha: 0.85 * night),
                const Color(0x00FFC766),
              ],
            ).createShader(
              Rect.fromCircle(center: const Offset(682, 452), radius: 76),
            ),
    );
  _dune(c, 556, 16, 0.2, lit(0xFFF0D3A0, 0xFF565472));
}

Color _sand(double night) =>
    Color.lerp(const Color(0xFFB98F5E), const Color(0xFF38354F), night)!;

/// The first mosque in Madinah: palm trunks under a roof of palm leaves.
void mosque(Canvas c, Moment m) {
  _sky(c, const Color(0xFF8CC0D6), const Color(0xFFFDF0CF));
  for (final (x, h) in const [
    (90.0, 330.0),
    (1180.0, 360.0),
    (1040.0, 270.0),
  ]) {
    _palm(c, Offset(x, 540), h, sin(m.t * 1.1 + x) * 0.05);
  }
  _gradient(c, const Rect.fromLTWH(0, 520, 1280, 200), const [
    Color(0xFFE8CB99),
    Color(0xFFCBA672),
  ]);
  // Back wall of mud brick.
  _gradient(c, const Rect.fromLTWH(190, 300, 900, 250), const [
    Color(0xFFCFA777),
    Color(0xFFB98D5D),
  ]);
  c
    ..save()
    ..clipRect(const Rect.fromLTWH(190, 300, 900, 250));
  for (var row = 0; row < 8; row++) {
    for (var x = 190.0 + (row.isEven ? 0 : 34); x < 1080; x += 68) {
      c.drawRect(
        Rect.fromLTWH(x, 304.0 + row * 31, 62, 26),
        _line(const Color(0x1F5B3A1E), 2),
      );
    }
  }
  c.restore();
  // Mats in rows.
  for (var row = 0; row < 3; row++) {
    final y = 556.0 + row * 24;
    final w = 820.0 + row * 120;
    c.drawPath(
      Path()
        ..moveTo(640 - w / 2, y)
        ..lineTo(640 + w / 2, y)
        ..lineTo(640 + w / 2 + 14, y + 15)
        ..lineTo(640 - w / 2 - 14, y + 15)
        ..close(),
      _fill(
        Color.lerp(const Color(0xFF8FA06A), const Color(0xFF6E8656), row / 2)!,
      ),
    );
  }
  // Light through the leaves.
  for (var i = 0; i < 5; i++) {
    final x = 300.0 + i * 165 + 14 * sin(m.t * 0.6 + i);
    c.drawPath(
      Path()
        ..moveTo(x, 262)
        ..lineTo(x + 34, 262)
        ..lineTo(x + 120, 660)
        ..lineTo(x + 30, 660)
        ..close(),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(
              0xFFFFF2C2,
            ).withValues(alpha: 0.42 + 0.1 * sin(m.t + i)),
            const Color(0x00FFF2C2),
          ],
        ).createShader(const Rect.fromLTWH(0, 262, 1280, 400)),
    );
  }
  // Trunks, then the roof.
  for (var i = 0; i < 6; i++) {
    final x = 205.0 + i * 170;
    _gradient(c, Rect.fromLTWH(x, 260, 30, 320), const [
      Color(0xFF7A5636),
      Color(0xFF96704A),
    ]);
    for (var y = 272.0; y < 572; y += 22) {
      c.drawLine(
        Offset(x, y),
        Offset(x + 30, y + 8),
        _line(const Color(0x554A2F18), 3),
      );
    }
  }
  c.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTRB(150, 246, 1130, 270),
      const Radius.circular(8),
    ),
    _fill(const Color(0xFF7A5636)),
  );
  // Palm leaves laid across it, their tips hanging.
  for (var layer = 0; layer < 3; layer++) {
    for (var x = 140.0 + layer * 13; x < 1130; x += 38) {
      final tip = x + 8 * sin(x) + 3 * sin(m.t * 1.6 + x / 60);
      final low = 262.0 + layer * 14 + 16 * sin(x * 1.7).abs();
      c.drawPath(
        Path()
          ..moveTo(x - 24, 206.0 + layer * 10)
          ..lineTo(x + 24, 206.0 + layer * 10)
          ..quadraticBezierTo(x + 18, low - 22, tip, low)
          ..quadraticBezierTo(x - 18, low - 22, x - 24, 206.0 + layer * 10)
          ..close(),
        _fill(
          const [Color(0xFF4E6B3C), Color(0xFF64824A), Color(0xFF7B975A)][2 -
              layer],
        ),
      );
    }
  }
}

/// An open Qur'an on its stand by a lamp, and nobody there.
void quran(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1C2B47),
    Color(0xFF3A3A55),
  ]);
  final window = _arch(const Rect.fromLTWH(430, 60, 420, 440));
  c
    ..save()
    ..clipPath(window);
  _gradient(c, const Rect.fromLTWH(430, 60, 420, 440), const [
    Color(0xFF0F1E3D),
    Color(0xFF4D6A94),
  ]);
  _stars(c, const Rect.fromLTWH(440, 70, 400, 330), m.t, 46);
  c
    ..restore()
    ..drawPath(window, _line(const Color(0xFFB08B5A), 16));
  _gradient(c, const Rect.fromLTWH(0, 500, 1280, 220), const [
    Color(0xFF6A5040),
    Color(0xFF46342B),
  ]);
  final glow = 0.88 + 0.07 * sin(m.t * 6) + 0.05 * sin(m.t * 15);
  _lantern(c, const Offset(930, 250), glow, sin(m.t * 0.8) * 0.03);
  c.drawCircle(
    const Offset(640, 440),
    330,
    Paint()
      ..shader =
          RadialGradient(
            colors: [
              const Color(0xFFFFDC93).withValues(alpha: 0.5 * glow),
              const Color(0x00FFDC93),
            ],
          ).createShader(
            Rect.fromCircle(center: const Offset(640, 440), radius: 330),
          ),
  );
  c
    ..save()
    ..translate(640, 612)
    ..scale(2.5);
  _shadow(c, 58);
  _book(c);
  c.restore();
  // Motes of light rise from the page.
  final random = Random(11);
  for (var i = 0; i < 26; i++) {
    final life =
        (m.t * (0.1 + 0.08 * random.nextDouble()) + random.nextDouble()) % 1;
    final x = 640 + (random.nextDouble() - 0.5) * 300 + 16 * sin(m.t + i);
    c.drawCircle(
      Offset(x, 420 - 290 * life),
      1.6 + random.nextDouble() * 2.4,
      _fill(const Color(0xFFFFE8B0).withValues(alpha: 0.85 * sin(pi * life))),
    );
  }
}
