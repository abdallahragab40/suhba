part of 'film.dart';

/// Draws something around its own origin, on the floor.
typedef Prop = void Function(Canvas c, Moment m);

// ── Madinah ───────────────────────────────────────────────────────────────

/// A lane between mud-brick houses. [steps] sets of footprints go up it;
/// [joined] lights both doors and a path of light between them. In [makkah]
/// there are mountains behind it and no palms.
Scene lane({
  int steps = 0,
  bool joined = false,
  bool noon = false,
  bool makkah = false,
}) => (c, m) {
  _sky(
    c,
    noon ? const Color(0xFF5FB0DA) : const Color(0xFF84BCD4),
    noon ? const Color(0xFFE9F3DC) : const Color(0xFFFCE7BF),
  );
  if (noon) {
    _glow(c, const Offset(640, 110), 230, const Color(0xFFFFF0B0), 0.9);
    c.drawCircle(const Offset(640, 110), 54, _fill(const Color(0xFFFFF4C6)));
  }
  if (makkah) {
    _hills(c, 440, 170, 0.4, const Color(0xFFB08A6C), m, 1);
    _hills(c, 450, 80, 2.1, const Color(0xFF9A7458), m, 1);
  } else {
    for (final (x, h) in const [
      (500.0, 250.0),
      (800.0, 290.0),
      (690.0, 190.0),
    ]) {
      _palm(c, Offset(x, 440), h, sin(m.t * 1.1 + x) * 0.04);
    }
  }
  _gradient(c, const Rect.fromLTWH(0, 430, 1280, 290), const [
    Color(0xFFEACF9F),
    Color(0xFFCFAC78),
  ]);
  final light = joined ? m.share(0.35, 0.65) : 0.0;
  _house(c, const Rect.fromLTRB(-20, 190, 250, 560), doorAt: 120, lit: light);
  _house(c, const Rect.fromLTRB(250, 270, 440, 490), doorAt: 345);
  _house(
    c,
    const Rect.fromLTRB(1030, 170, 1300, 560),
    doorAt: 1150,
    lit: light,
  );
  _house(c, const Rect.fromLTRB(850, 280, 1030, 490), doorAt: 935);
  if (light > 0) {
    final path = Path()
      ..moveTo(120, 566)
      ..quadraticBezierTo(640, 640, 1150, 566);
    final metric = path.computeMetrics().first;
    final shown = metric.extractPath(0, metric.length * m.share(0.35, 0.95));
    c
      ..drawPath(shown, _line(const Color(0x55FFE08A), 34))
      ..drawPath(shown, _line(const Color(0xFFFFE9AE), 10));
  }
  // The first set is a small one.
  if (steps > 0) {
    _walk(
      c,
      const Offset(820, 640),
      const Offset(620, 452),
      m.share(0.05, 0.8),
      0.85,
    );
  }
  if (steps > 1) {
    _walk(
      c,
      const Offset(740, 640),
      const Offset(585, 452),
      m.share(0.2, 0.95),
      1.2,
    );
  }
};

void _house(Canvas c, Rect r, {required double doorAt, double lit = 0}) {
  _gradient(c, r, const [Color(0xFFD9B384), Color(0xFFB98C5C)]);
  c.drawRect(
    Rect.fromLTWH(r.left - 6, r.top - 12, r.width + 12, 18),
    _fill(const Color(0xFFC49A6A)),
  );
  // Beams of the roof.
  for (var x = r.left + 24; x < r.right - 10; x += 36) {
    c.drawCircle(Offset(x, r.top + 24), 6, _fill(const Color(0xFF7A5636)));
  }
  final h = r.height * 0.36;
  final door = Rect.fromLTWH(doorAt - h * 0.28, r.bottom - h, h * 0.56, h);
  c.drawRect(
    door,
    _fill(Color.lerp(const Color(0xFF6B4527), const Color(0xFFFFD98A), lit)!),
  );
  if (lit > 0) {
    _glow(c, door.center, h, const Color(0xFFFFE08A), 0.6 * lit);
  } else {
    for (var x = door.left + 10; x < door.right - 4; x += 12) {
      c.drawLine(
        Offset(x, door.top + 4),
        Offset(x, door.bottom),
        _line(const Color(0x44301A0C), 2.5),
      );
    }
  }
  _window(
    c,
    Offset(r.left + r.width * 0.75, r.top + r.height * 0.34),
    r.height / 260,
    0,
  );
}

/// Stalls under awnings; [goods] puts the cheese and butter in front, [steps]
/// the footprints of one who passes and of one who comes after.
Scene market({bool goods = false, bool steps = false}) => (c, m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 400, 60, 1, const Color(0xFFC9A27A), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 440, 1280, 280), const [
    Color(0xFFEACF9F),
    Color(0xFFCFAC78),
  ]);
  const cloths = [Color(0xFFC96F5C), Color(0xFF3E7F8C), Color(0xFFD5A445)];
  for (var i = 0; i < 3; i++) {
    final x = 70.0 + i * 400;
    for (final post in [x + 14, x + 326]) {
      c.drawRect(
        Rect.fromLTWH(post, 230, 12, 290),
        _fill(const Color(0xFF7A5636)),
      );
    }
    c.drawRect(
      Rect.fromLTWH(x + 20, 430, 312, 88),
      _fill(const Color(0xFF9A7148)),
    );
    // Baskets of dates, grain and herbs.
    for (var j = 0; j < 3; j++) {
      final at = Offset(x + 70 + j * 106, 428);
      final heap = const [
        Color(0xFF6E3B24),
        Color(0xFFE6C372),
        Color(0xFF6E9B6F),
      ][(i + j) % 3];
      c
        ..drawOval(
          Rect.fromCenter(
            center: at - const Offset(0, 20),
            width: 82,
            height: 46,
          ),
          _fill(heap),
        )
        ..drawPath(
          Path()
            ..moveTo(at.dx - 45, at.dy - 22)
            ..lineTo(at.dx + 45, at.dy - 22)
            ..lineTo(at.dx + 33, at.dy + 18)
            ..lineTo(at.dx - 33, at.dy + 18)
            ..close(),
          _fill(const Color(0xFFC89B5E)),
        )
        ..drawLine(
          at - const Offset(38, 4),
          at + const Offset(38, -4),
          _line(const Color(0x55603A18), 3),
        );
    }
    // Awning, stirred by the wind.
    for (var k = 0; k < 8; k++) {
      final wind = 5 * sin(m.t * 1.8 + k * 0.6 + i);
      c.drawPath(
        Path()
          ..moveTo(x + 24 + k * 38, 190)
          ..lineTo(x + 62 + k * 38, 190)
          ..lineTo(x + 44 + k * 44, 276 + wind)
          ..quadraticBezierTo(
            x + 22 + k * 44,
            300 + wind,
            x + k * 44,
            276 + wind,
          )
          ..close(),
        _fill(k.isEven ? cloths[i] : const Color(0xFFFBF1DC)),
      );
    }
  }
  if (steps) {
    _walk(
      c,
      const Offset(1200, 560),
      const Offset(420, 590),
      m.share(0, 0.5),
      0.9,
    );
    _walk(
      c,
      const Offset(1200, 606),
      const Offset(500, 618),
      m.share(0.35, 0.8),
      1.25,
    );
  }
  if (goods) {
    c
      ..save()
      ..translate(640, 612)
      ..scale(m.share(0.2, 0.4));
    _shadow(c, 170);
    _jar(c, const Offset(80, 0), const Color(0xFFB5653F));
    for (final (x, y) in const [(-110.0, 0.0), (-50.0, 0.0), (-80.0, -34.0)]) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x - 34, y - 36, 68, 36),
          const Radius.circular(16),
        ),
        _fill(y < 0 ? const Color(0xFFFFFAEC) : const Color(0xFFF1E6CC)),
      );
    }
    c.restore();
  }
};

void _jar(Canvas c, Offset at, Color color) => c
  ..drawPath(
    Path()
      ..moveTo(at.dx - 22, at.dy)
      ..cubicTo(
        at.dx - 80,
        at.dy - 60,
        at.dx - 50,
        at.dy - 108,
        at.dx - 22,
        at.dy - 118,
      )
      ..lineTo(at.dx + 22, at.dy - 118)
      ..cubicTo(
        at.dx + 50,
        at.dy - 108,
        at.dx + 80,
        at.dy - 60,
        at.dx + 22,
        at.dy,
      )
      ..close(),
    _fill(color),
  )
  ..drawOval(
    Rect.fromCenter(center: at - const Offset(0, 120), width: 62, height: 18),
    _fill(const Color(0xFFF6DE93)),
  )
  ..drawOval(
    Rect.fromCenter(center: at - const Offset(0, 120), width: 62, height: 18),
    _line(const Color(0xFF8A4A2D), 5),
  );

// ── Inside ────────────────────────────────────────────────────────────────

/// A plain room with a mat, where [prop] is the only thing to look at.
Scene room(Prop prop, {bool door = false, bool night = false}) => (c, m) {
  _gradient(
    c,
    Offset.zero & filmSize,
    night
        ? const [Color(0xFF4A4259), Color(0xFF6B5560)]
        : const [Color(0xFFE2C294), Color(0xFFC99E6C)],
  );
  _gradient(
    c,
    const Rect.fromLTWH(0, 470, 1280, 250),
    night
        ? const [Color(0xFF5A474C), Color(0xFF3E3138)]
        : const [Color(0xFFB88C5D), Color(0xFF94693F)],
  );
  // Window, or an open door with the light coming in.
  final opening = door
      ? const Rect.fromLTWH(900, 130, 190, 342)
      : const Rect.fromLTWH(920, 120, 150, 150);
  final open = door ? m.share(0.1, 0.45) : 1.0;
  c.drawRect(opening.inflate(12), _fill(const Color(0xFF7A5636)));
  c
    ..save()
    ..clipRect(opening);
  _gradient(
    c,
    opening,
    night
        ? const [Color(0xFF14284A), Color(0xFF9A7A86)]
        : const [Color(0xFF9FD0E0), Color(0xFFFFF3CF)],
  );
  if (night) _stars(c, opening, m.t, 12);
  if (door) {
    c.drawRect(
      Rect.fromLTWH(
        opening.left,
        opening.top,
        opening.width * (1 - open),
        opening.height,
      ),
      _fill(const Color(0xFF6B4527)),
    );
  }
  c.restore();
  if (!night) {
    c.drawPath(
      Path()
        ..moveTo(opening.left, opening.bottom)
        ..lineTo(opening.right, opening.bottom)
        ..lineTo(opening.left + 20, 660)
        ..lineTo(opening.left - 420, 660)
        ..close(),
      _fill(const Color(0xFFFFF3C4).withValues(alpha: 0.28 * open)),
    );
  }
  // A shelf with jars.
  c.drawRect(
    const Rect.fromLTWH(110, 250, 290, 14),
    _fill(const Color(0xFF7A5636)),
  );
  for (final (x, color) in const [
    (160.0, Color(0xFFB5653F)),
    (255.0, Color(0xFF8C5A3C)),
    (350.0, Color(0xFFC9874F)),
  ]) {
    c
      ..save()
      ..translate(x, 250)
      ..scale(0.62);
    _jar(c, Offset.zero, color);
    c.restore();
  }
  // Mat.
  c.drawPath(
    Path()
      ..moveTo(330, 490)
      ..lineTo(950, 490)
      ..lineTo(1050, 606)
      ..lineTo(230, 606)
      ..close(),
    _fill(night ? const Color(0xFF6E6A58) : const Color(0xFFDCC486)),
  );
  for (var i = 1; i < 6; i++) {
    final y = 490 + i * 19.5;
    c.drawLine(
      Offset(330 - i * 16, y),
      Offset(950 + i * 16, y),
      _line(const Color(0x33604020), 3),
    );
  }
  c
    ..save()
    ..translate(640, 560);
  prop(c, m);
  c.restore();
};

void _bird(Canvas c, Moment m, Offset at, double scale, {bool left = false}) {
  final flap = max(0, sin(m.t * 1.1)) > 0.93 ? 12 * sin(m.t * 40) : 0.0;
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..scale(left ? -scale : scale, scale);
  for (final x in const [-8.0, 10.0]) {
    c.drawLine(
      Offset(x, -20),
      Offset(x + 3, 0),
      _line(const Color(0xFFB5523B), 4),
    );
  }
  c
    // Tail, body, belly, wing.
    ..drawPath(
      Path()
        ..moveTo(-34, -54)
        ..lineTo(-92, -70)
        ..lineTo(-84, -44)
        ..close(),
      _fill(const Color(0xFF6B4A38)),
    )
    ..drawOval(
      const Rect.fromLTRB(-50, -88, 46, -14),
      _fill(const Color(0xFF9A6B4C)),
    )
    ..drawOval(
      const Rect.fromLTRB(-26, -66, 44, -16),
      _fill(const Color(0xFFF1DDBB)),
    )
    ..drawPath(
      Path()
        ..moveTo(18, -66)
        ..quadraticBezierTo(-30, -84 - flap, -62, -46 - flap * 2)
        ..quadraticBezierTo(-20, -34, 18, -66),
      _fill(const Color(0xFF6B4A38)),
    );
  final nod = 3 * sin(m.t * 5);
  c
    ..drawCircle(Offset(38, -92 + nod), 29, _fill(const Color(0xFF9A6B4C)))
    ..drawPath(
      Path()
        ..moveTo(62, -100 + nod)
        ..lineTo(90, -90 + nod)
        ..lineTo(62, -82 + nod)
        ..close(),
      _fill(const Color(0xFFD9583B)),
    )
    ..drawCircle(Offset(46, -98 + nod), 6, _fill(const Color(0xFF241814)))
    ..drawCircle(Offset(48, -100 + nod), 2, _fill(Colors.white))
    ..restore();
}

void _birdHops(Canvas c, Moment m) {
  final hop = (m.t * 0.9) % 2;
  final x = hop < 1 ? -150 + 300 * hop : 150 - 300 * (hop - 1);
  final up = 46 * sin(m.t * 0.9 * pi * 3).abs();
  c.drawOval(
    Rect.fromCenter(center: Offset(x, 4), width: 130 - up, height: 20),
    _fill(const Color(0x33000000)),
  );
  _bird(c, m, Offset(x, -up), 1.3, left: hop >= 1);
}

void _birdAtDoor(Canvas c, Moment m) {
  _shadow(c, 70);
  _bird(c, m, Offset(0, -16 * sin(m.t * 5).abs() * m.share(0.4, 0.5)), 1.5);
}

/// Food for the journey: 0 being made ready, 1 with nothing to tie it, 2 the
/// belt torn in two, 3 tied.
Prop _provisions(int stage) => (c, m) {
  _shadow(c, 250);
  final ready = stage == 0 ? m.share(0.2, 0.7) : 1.0;
  const belt = Color(0xFFC0503F);
  // The bundle of food.
  c
    ..save()
    ..translate(-130, 0)
    ..scale(1.2 * ready)
    ..drawPath(
      Path()
        ..moveTo(-84, -10)
        ..cubicTo(-110, -80, -50, -100, -20, -112)
        ..lineTo(-34, -146)
        ..lineTo(0, -126)
        ..lineTo(34, -146)
        ..lineTo(20, -112)
        ..cubicTo(50, -100, 110, -80, 84, -10)
        ..quadraticBezierTo(0, 12, -84, -10),
      _fill(const Color(0xFFF3E3C0)),
    )
    ..drawLine(
      const Offset(-30, -100),
      const Offset(-48, -40),
      _line(const Color(0x33604020), 4),
    )
    ..drawLine(
      const Offset(30, -100),
      const Offset(48, -40),
      _line(const Color(0x33604020), 4),
    )
    ..restore();
  // The waterskin.
  c
    ..save()
    ..translate(150, 0)
    ..scale(1.2 * ready)
    ..drawPath(
      Path()
        ..moveTo(-74, -20)
        ..cubicTo(-96, -90, -30, -96, -12, -122)
        ..lineTo(-18, -150)
        ..lineTo(18, -150)
        ..lineTo(12, -122)
        ..cubicTo(30, -96, 96, -90, 74, -20)
        ..quadraticBezierTo(0, 16, -74, -20),
      _fill(const Color(0xFF8C5A3C)),
    )
    ..drawOval(
      const Rect.fromLTRB(-44, -76, -18, -34),
      _fill(const Color(0x33FFFFFF)),
    )
    ..restore();
  if (stage == 1) {
    // The belt, laid out.
    final metric =
        (Path()
              ..moveTo(-330, 26)
              ..cubicTo(-160, -30, 120, 70, 330, 16))
            .computeMetrics()
            .first;
    c.drawPath(
      metric.extractPath(0, metric.length * m.share(0.45, 0.85)),
      _line(belt, 24),
    );
  }
  if (stage == 2) {
    final apart = 26 * m.share(0.3, 0.7);
    for (final s in const [-1.0, 1.0]) {
      c.drawPath(
        Path()
          ..moveTo(-320, 20 + s * apart * 0.7)
          ..cubicTo(
            -160,
            -30 + s * apart,
            120,
            62 + s * apart,
            320,
            14 + s * apart,
          ),
        _line(s < 0 ? belt : const Color(0xFFA94435), 13),
      );
    }
  }
  if (stage == 3) {
    for (final (x, from) in const [(150.0, 0.1), (-130.0, 0.45)]) {
      final on = m.share(from, from + 0.3);
      if (on == 0) continue;
      c
        ..drawLine(
          Offset(x - 27 * on, -136),
          Offset(x + 27 * on, -136),
          _line(belt, 17),
        )
        ..drawPath(
          Path()
            ..moveTo(x, -136)
            ..quadraticBezierTo(x + 50 * on, -150, x + 60 * on, -92)
            ..moveTo(x, -136)
            ..quadraticBezierTo(x - 40 * on, -140, x - 50 * on, -86),
          _line(belt, 11),
        );
    }
  }
};

/// One heap of coins becomes two equal ones.
void _coins(Canvas c, Moment m) {
  _shadow(c, 220);
  final apart = 150 * m.share(0.4, 0.8);
  for (final side in const [-1.0, 1.0]) {
    for (var row = 0; row < 5; row++) {
      for (var i = 0; i < 5 - row; i++) {
        final at = Offset(
          side * (apart + 24) + (i - (4 - row) / 2) * 42,
          -14.0 - row * 21,
        );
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
          )
          ..drawOval(
            Rect.fromCenter(center: at, width: 32, height: 14),
            _line(const Color(0xFFC99A3B), 3),
          );
      }
    }
  }
}

void _cup(Canvas c, double full) {
  _shadow(c, 80);
  final bowl = Path()
    ..moveTo(-88, -110)
    ..cubicTo(-80, -30, -44, 0, 0, 0)
    ..cubicTo(44, 0, 80, -30, 88, -110)
    ..close();
  c
    ..drawPath(bowl, _fill(const Color(0xFF9A6538)))
    ..drawLine(
      const Offset(-74, -62),
      const Offset(74, -62),
      _line(const Color(0x55512E12), 5),
    )
    ..drawOval(
      const Rect.fromLTRB(-88, -130, 88, -90),
      _fill(const Color(0xFF6B4020)),
    );
  if (full > 0) {
    c.drawOval(
      Rect.fromCenter(
        center: const Offset(0, -109),
        width: 160 * full,
        height: 32 * full,
      ),
      _fill(const Color(0xFFFFFDF5)),
    );
  }
  c.drawOval(
    const Rect.fromLTRB(-88, -130, 88, -90),
    _line(const Color(0xFFB98150), 6),
  );
}

void _milk(Canvas c, Moment m) {
  _glow(
    c,
    const Offset(0, -110),
    260,
    const Color(0xFFFFF3C4),
    0.5 + 0.12 * sin(m.t * 2),
  );
  c.scale(1.5);
  _cup(c, 1);
}

void _milkDrunk(Canvas c, Moment m) {
  _glow(c, const Offset(0, -110), 260, const Color(0xFFFFF3C4), 0.6);
  c.scale(1.5);
  _cup(c, 1 - m.share(0.45, 0.9));
}

/// The cup goes from place to place; each place lights up, the cup stays full.
void cupGoesRound(Canvas c, Moment m) {
  room((c, m) {
    const places = 7;
    final at = m.share(0.25, 0.95) * (places - 1);
    Offset seat(double i) =>
        Offset(-390 + i * 130, -54 - 70 * sin(pi * i / (places - 1)));
    for (var i = 0; i < places; i++) {
      final fed = (at - i + 0.4).clamp(0.0, 1.0);
      c.drawOval(
        Rect.fromCenter(
          center: seat(i.toDouble()) + const Offset(0, 40),
          width: 112,
          height: 40,
        ),
        _fill(
          Color.lerp(const Color(0xFFA9805A), const Color(0xFF5C8F6D), fed)!,
        ),
      );
      if (fed > 0) {
        _glow(
          c,
          seat(i.toDouble()) + const Offset(0, 36),
          78,
          const Color(0xFFFFF0B0),
          0.55 * fed,
        );
      }
    }
    final now = seat(at);
    c
      ..translate(now.dx, now.dy + 36)
      ..scale(0.72);
    _cup(c, 1);
  })(c, m);
}

/// Sandals, and the sound of their steps.
void _sandals(Canvas c, Moment m) {
  _glow(
    c,
    const Offset(0, -60),
    330,
    const Color(0xFFFFE2A0),
    0.45 * m.share(0.1, 0.4),
  );
  for (final (x, beat) in const [(-62.0, 0.0), (62.0, 0.5)]) {
    final step = (m.t * 0.8 + beat) % 1;
    final lift = step < 0.35 ? 26 * sin(pi * step / 0.35) : 0.0;
    if (step >= 0.35) {
      for (var ring = 0; ring < 3; ring++) {
        final grow = (step - 0.35) / 0.65;
        c.drawOval(
          Rect.fromCenter(
            center: Offset(x, 10),
            width: 130 + 120 * grow + ring * 34,
            height: 34 + 30 * grow + ring * 10,
          ),
          _line(const Color(0xFFFFE9AE).withValues(alpha: 0.6 * (1 - grow)), 4),
        );
      }
    }
    c
      ..save()
      ..translate(x, -lift)
      ..rotate(x < 0 ? -0.1 : 0.1);
    Path sole(double inset) => Path()
      ..moveTo(0, -128 + inset)
      ..cubicTo(52 - inset, -126 + inset, 44 - inset, -60, 30 - inset, -34)
      ..cubicTo(40 - inset, 0, 26 - inset, 18 - inset, 0, 18 - inset)
      ..cubicTo(-26 + inset, 18 - inset, -40 + inset, 0, -30 + inset, -34)
      ..cubicTo(-44 + inset, -60, -52 + inset, -126 + inset, 0, -128 + inset)
      ..close();
    c
      ..drawPath(sole(0), _fill(const Color(0xFF5A3216)))
      ..drawPath(sole(7), _fill(const Color(0xFFC08A58)))
      ..drawPath(
        Path()
          ..moveTo(0, -102)
          ..quadraticBezierTo(-4, -74, -33, -50)
          ..moveTo(0, -102)
          ..quadraticBezierTo(4, -74, 33, -50)
          ..moveTo(-28, -18)
          ..lineTo(28, -18),
        _line(const Color(0xFF6B3A1A), 9),
      )
      ..restore();
  }
}

/// Water poured for washing, then a mat laid out to pray.
void _washing(Canvas c, Moment m) {
  final mat = m.share(0.5, 0.8);
  c
    ..drawPath(
      Path()
        ..moveTo(40, -64)
        ..lineTo(40 + 250 * mat, -64)
        ..lineTo(52 + 280 * mat, 30)
        ..lineTo(22, 30)
        ..close(),
      _fill(const Color(0xFF2F6B58)),
    )
    ..drawPath(
      Path()
        ..moveTo(56, -52)
        ..lineTo(40 + 230 * mat, -52)
        ..lineTo(44 + 258 * mat, 18)
        ..lineTo(42, 18)
        ..close(),
      _line(const Color(0xFFE3C480), 4),
    )
    ..drawOval(
      const Rect.fromLTRB(-300, -34, -100, 22),
      _fill(const Color(0xFF8C5A3C)),
    )
    ..drawOval(
      const Rect.fromLTRB(-286, -30, -114, 6),
      _fill(const Color(0xFF8CC7DB)),
    );
  final pour = m.share(0.05, 0.15) * (1 - m.share(0.42, 0.5));
  if (pour > 0) {
    c.drawPath(
      Path()
        ..moveTo(-170, -150)
        ..quadraticBezierTo(-198, -120, -200, -14),
      _line(const Color(0xFFB5E2F0).withValues(alpha: pour), 12),
    );
    for (var i = 0; i < 3; i++) {
      final ring = (m.t * 0.9 + i / 3) % 1;
      c.drawOval(
        Rect.fromCenter(
          center: const Offset(-200, -12),
          width: 130 * ring,
          height: 26 * ring,
        ),
        _line(Colors.white.withValues(alpha: (1 - ring) * pour), 3),
      );
    }
  }
  c
    ..save()
    ..translate(-96, -134)
    ..rotate(-0.95 * pour);
  _jar(c, const Offset(0, 60), const Color(0xFFB5653F));
  c.restore();
}

// ── Out of the town ───────────────────────────────────────────────────────

/// The cave at night: one comes with news, or the sheep are brought by.
Scene caveNight({bool sheep = false}) => (c, m) {
  _sky(c, const Color(0xFF101F42), const Color(0xFF41527E));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 330), m.t, 90);
  _crescent(c, Offset(1060 - 16 * m.t, 130), 34);
  _thawr(c, 1);
  if (!sheep) {
    _footprint(
      c,
      const Offset(1262, 590),
      const Offset(730, 572),
      m.share(0.35, 0.95),
      _sand(1),
      const [0],
    );
    return;
  }
  for (var i = 0; i < 5; i++) {
    final x = 1180 - 70.0 * i - 380 * m.share(0, 1) + 10 * sin(i * 3.0);
    _sheep(c, Offset(x, 592 + 14 * sin(i * 2.0)), m.t * 5 + i);
  }
};

void _sheep(Canvas c, Offset at, double pace) {
  c
    ..save()
    ..translate(at.dx, at.dy);
  for (final (x, phase) in const [
    (-18.0, 0.0),
    (-8.0, 2.0),
    (12.0, 1.0),
    (20.0, 3.0),
  ]) {
    c.drawLine(
      Offset(x, -16),
      Offset(x + 5 * sin(pace + phase), 4),
      _line(const Color(0xFF4A3F44), 5),
    );
  }
  for (final (x, y) in const [
    (-18.0, -26.0),
    (0.0, -33.0),
    (18.0, -27.0),
    (0.0, -21.0),
  ]) {
    c.drawCircle(Offset(x, y), 15, _fill(const Color(0xFFD9D4DC)));
  }
  c
    ..drawOval(
      const Rect.fromLTRB(-46, -42, -24, -18),
      _fill(const Color(0xFF5B4E55)),
    )
    ..restore();
}

/// From inside the cave, looking out. With [steps], footprints pass just
/// below its mouth.
Scene insideCave({bool steps = false}) => (c, m) {
  _sky(c, const Color(0xFF86B9D3), const Color(0xFFFCE3B4));
  _dune(c, 330, 30, 1, const Color(0xFFE5C28E));
  _dune(c, 400, 16, 0.4, const Color(0xFFF0D3A0));
  if (steps) {
    _footprint(
      c,
      const Offset(930, 440),
      const Offset(330, 452),
      m.share(0.1, 0.85),
      _sand(0),
      const [-14, 10],
    );
  }
  final rock = Path()
    ..fillType = PathFillType.evenOdd
    ..addRect(Offset.zero & filmSize)
    ..moveTo(300, 500)
    ..cubicTo(270, 330, 340, 190, 470, 140)
    ..cubicTo(600, 90, 760, 100, 850, 170)
    ..cubicTo(960, 250, 990, 390, 960, 500)
    ..quadraticBezierTo(640, 470, 300, 500)
    ..close();
  c.drawPath(rock, _fill(const Color(0xFF3B2A2A)));
  for (final (x, y, w, h) in const [
    (40.0, 120.0, 220.0, 150.0),
    (1010.0, 80.0, 230.0, 180.0),
    (60.0, 400.0, 200.0, 130.0),
    (1030.0, 380.0, 210.0, 150.0),
    (420.0, 10.0, 420.0, 70.0),
  ]) {
    c.drawPath(
      Path()
        ..moveTo(x, y + h * 0.4)
        ..lineTo(x + w * 0.4, y)
        ..lineTo(x + w, y + h * 0.3)
        ..lineTo(x + w * 0.7, y + h)
        ..close(),
      _fill(const Color(0x18FFE2C0)),
    );
  }
  _gradient(c, const Rect.fromLTWH(0, 560, 1280, 160), const [
    Color(0x00000000),
    Color(0x66000000),
  ]);
  // Calm: the light grows warm and fills the cave.
  if (!steps) {
    _glow(
      c,
      const Offset(640, 400),
      620,
      const Color(0xFFFFDF9A),
      0.75 * m.share(0.1, 0.8),
    );
  }
};

/// The tents at al-Hudaybiyah: 0 the way is closed and the treaty written,
/// 1 nobody moves, 2 one tent is lit, 3 one begins and the others follow.
Scene camp(int stage) => (c, m) {
  final dusk = stage == 2 ? 1.0 : (stage == 1 ? 0.55 : 0.0);
  _sky(
    c,
    Color.lerp(const Color(0xFF84BCD4), const Color(0xFF26325A), dusk)!,
    Color.lerp(const Color(0xFFFCE7BF), const Color(0xFFB9806C), dusk)!,
  );
  if (dusk > 0.9) _stars(c, const Rect.fromLTWH(0, 0, 1280, 260), m.t, 50);
  _hills(
    c,
    380,
    90,
    0.8,
    Color.lerp(const Color(0xFFC39C76), const Color(0xFF5B4A62), dusk)!,
    m,
    1,
  );
  _dune(
    c,
    430,
    14,
    0.6,
    Color.lerp(const Color(0xFFEACF9F), const Color(0xFF75607A), dusk)!,
  );
  const tents = [
    (150.0, 470.0, 0.8),
    (420.0, 455.0, 0.7),
    (870.0, 455.0, 0.7),
    (1130.0, 470.0, 0.8),
    (270.0, 585.0, 1.1),
    (1010.0, 585.0, 1.1),
    (640.0, 560.0, 1.25),
  ];
  for (final (i, (x, y, scale)) in tents.indexed) {
    final lit = switch (stage) {
      2 => i == tents.length - 1 ? m.share(0.05, 0.25) : 0.0,
      3 =>
        i == tents.length - 1
            ? m.share(0, 0.15)
            : m.share(0.3 + i * 0.08, 0.45 + i * 0.08),
      _ => 0.0,
    };
    _tent(c, Offset(x, y), scale, lit, dusk, m.t + i);
  }
  if (stage == 0) {
    // The treaty.
    final open = m.share(0.6, 0.85);
    if (open == 0) return;
    final sheet = Rect.fromCenter(
      center: const Offset(640, 260),
      width: 250,
      height: 250 * open,
    );
    c.drawRect(sheet, _fill(const Color(0xFFFBF0D3)));
    for (var y = sheet.top + 34; y < sheet.bottom - 20; y += 30) {
      c.drawLine(
        Offset(sheet.left + 30, y),
        Offset(sheet.right - 30, y),
        _line(const Color(0x77604A2E), 5),
      );
    }
    for (final y in [sheet.top, sheet.bottom]) {
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(640, y), width: 290, height: 24),
          const Radius.circular(12),
        ),
        _fill(const Color(0xFFA97C4C)),
      );
    }
  }
};

void _tent(
  Canvas c,
  Offset at,
  double scale,
  double lit,
  double dusk,
  double t,
) {
  final cloth = Color.lerp(
    const Color(0xFF8A6A50),
    const Color(0xFF4F4158),
    dusk,
  )!;
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..scale(scale);
  if (lit > 0) {
    _glow(c, const Offset(0, -50), 190, const Color(0xFFFFD98A), 0.7 * lit);
  }
  final wind = 3 * sin(t * 1.7);
  c
    ..drawPath(
      Path()
        ..moveTo(-130, 0)
        ..quadraticBezierTo(-50, -70 + wind, 0, -140)
        ..quadraticBezierTo(50, -70 + wind, 130, 0)
        ..close(),
      _fill(cloth),
    )
    ..drawPath(
      Path()
        ..moveTo(0, -140)
        ..quadraticBezierTo(50, -70 + wind, 130, 0)
        ..lineTo(64, 0)
        ..close(),
      _fill(const Color(0x33000000)),
    )
    ..drawPath(
      Path()
        ..moveTo(-34, 0)
        ..quadraticBezierTo(-12, -50, 0, -92)
        ..quadraticBezierTo(12, -50, 34, 0)
        ..close(),
      _fill(Color.lerp(const Color(0xFF3A2A28), const Color(0xFFFFDC94), lit)!),
    )
    ..drawLine(
      const Offset(0, -140),
      const Offset(0, -156),
      _line(const Color(0xFF5A3F2A), 6),
    )
    ..restore();
}

/// [count] moons come up, one after another.
Scene moons(int count) => (c, m) {
  _sky(c, const Color(0xFF14284A), const Color(0xFF5A6C93));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 460), m.t, 110);
  for (var i = 0; i < count; i++) {
    final from = 0.12 + i * 0.55 / count;
    final on = m.share(from, from + 0.08);
    if (on == 0) continue;
    final angle = pi - pi * (i + 0.5) / count;
    _crescent(
      c,
      Offset(640 + 500 * cos(angle), 470 - 350 * sin(angle)),
      min(30, 420 / count) * on,
      alpha: on,
    );
  }
  _dune(c, 520, 20, 0.5, const Color(0xFF4B4766));
  for (final (x, h) in const [(560.0, 250.0), (700.0, 210.0)]) {
    _palm(c, Offset(x, 540), h, sin(m.t + x) * 0.04);
  }
  _dune(c, 560, 12, 2, const Color(0xFF3B3856));
};

// ── Small things ──────────────────────────────────────────────────────────

void _glow(Canvas c, Offset at, double r, Color color, double alpha) =>
    c.drawCircle(
      at,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha.clamp(0.0, 1.0)),
            color.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: at, radius: r)),
    );

/// One walker's footprints up a lane, smaller as they go away.
void _walk(Canvas c, Offset from, Offset to, double shown, double size) {
  final way = to - from;
  final steps = way.distance ~/ 24;
  for (var i = 0; i < steps * shown; i++) {
    final far = way.dy < -100 ? 1 - 0.55 * i / steps : 1.0;
    final side = Offset(-way.dy, way.dx) / way.distance * (i.isEven ? 8 : -8);
    final at = from + way * (i / steps) + side * size * far;
    c
      ..save()
      ..translate(at.dx, at.dy)
      ..rotate(way.direction)
      ..drawOval(
        Rect.fromCenter(
          center: Offset.zero,
          width: 21 * size * far,
          height: 10 * size * far,
        ),
        _fill(const Color(0xFFA57C4C)),
      )
      ..restore();
  }
}
