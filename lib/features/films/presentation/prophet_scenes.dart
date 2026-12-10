part of 'film.dart';

// Scenes for the prophets' «في سطور», peace be upon them. Like every film,
// they draw no prophet and no angel: places, things, light, water and
// animals tell the story.

// ── The first days ────────────────────────────────────────────────────────

/// A garden of trees and flowers. [tree] stands alone in the middle, lit;
/// an [ember] goes down and away from it and dims.
Scene garden({bool tree = false, bool ember = false}) => (c, m) {
  _sky(c, const Color(0xFF8CC8DC), const Color(0xFFF4F0C8));
  _glow(c, const Offset(640, 120), 320, const Color(0xFFFFF6C8), 0.7);
  _hills(c, 420, 90, 0.9, const Color(0xFF7FAE72), m, 1);
  _hills(c, 470, 50, 2.2, const Color(0xFF5E9460), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 480, 1280, 240), const [
    Color(0xFF6FA866),
    Color(0xFF4C8550),
  ]);
  final random = Random(11);
  for (var i = 0; i < 9; i++) {
    final x = 60.0 + i * 145 + random.nextDouble() * 40;
    if (tree && (x - 640).abs() < 200) continue;
    _roundTree(c, Offset(x, 500 + random.nextDouble() * 30), 0.7, m.t + i);
  }
  if (tree) {
    _glow(c, const Offset(640, 330), 220, const Color(0xFFFFE9A8), 0.5);
    _roundTree(c, const Offset(640, 540), 1.3, m.t);
    for (final (x, y) in const [
      (600.0, 300.0),
      (680.0, 280.0),
      (650.0, 350.0),
    ]) {
      c.drawCircle(Offset(x, y), 11, _fill(const Color(0xFFE2A13E)));
    }
  }
  for (var i = 0; i < 40; i++) {
    final at = Offset(
      random.nextDouble() * 1280,
      560 + random.nextDouble() * 150,
    );
    c.drawCircle(
      at,
      5,
      _fill(
        const [Color(0xFFF6E7A8), Color(0xFFF2B7A2), Color(0xFFFFFFFF)][i % 3],
      ),
    );
  }
  if (ember) {
    final away = m.share(0.2, 1);
    final at = Offset(760 + 380 * away, 420 + 220 * away);
    _glow(
      c,
      at,
      70 * (1 - away * 0.6),
      const Color(0xFFE0582A),
      0.8 - away * 0.6,
    );
    c.drawCircle(
      at,
      12 * (1 - away * 0.6),
      _fill(
        Color.lerp(const Color(0xFFE0582A), const Color(0xFF5A3A2A), away)!,
      ),
    );
  }
};

void _roundTree(Canvas c, Offset foot, double scale, double t) {
  final sway = sin(t * 0.9) * 3;
  c
    ..save()
    ..translate(foot.dx, foot.dy)
    ..scale(scale)
    ..drawRect(
      const Rect.fromLTWH(-9, -120, 18, 120),
      _fill(const Color(0xFF7A5232)),
    )
    ..drawCircle(Offset(sway, -150), 72, _fill(const Color(0xFF3F7A45)))
    ..drawCircle(Offset(-45 + sway, -120), 50, _fill(const Color(0xFF4E8C50)))
    ..drawCircle(Offset(48 + sway, -125), 52, _fill(const Color(0xFF4A8A4E)))
    ..drawCircle(Offset(10 + sway, -190), 46, _fill(const Color(0xFF5A9C5A)))
    ..restore();
}

/// Seven heavens, and a light that rises to the [level]-th.
Scene heavens(int level) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF0E1A36),
    Color(0xFF2A3E6E),
  ]);
  _stars(c, Offset.zero & filmSize, m.t, 70, alpha: 0.8);
  for (var i = 1; i <= 7; i++) {
    final r = 120.0 + i * 95;
    c.drawArc(
      Rect.fromCircle(center: const Offset(640, 900), radius: r),
      pi * 1.08,
      pi * 0.84,
      false,
      _line(
        const Color(0xFFE9CF95).withValues(alpha: i == level ? 0.8 : 0.22),
        i == level ? 4 : 2,
      ),
    );
  }
  final rise = m.share(0.05, 0.7);
  final y = 900 - (120 + level * 95) * rise;
  _glow(c, Offset(640, y), 110, const Color(0xFFFFF0B8), 0.9);
  c.drawCircle(Offset(640, y), 14, _fill(const Color(0xFFFFF8DC)));
};

// ── Water ─────────────────────────────────────────────────────────────────

/// The ark: [stage] 0 built on dry land, 1 on the flood in the rain, 2 come
/// to rest on a mountain as the water goes down.
Scene ark(int stage) => (c, m) {
  final storm = stage == 1;
  _sky(
    c,
    storm ? const Color(0xFF2E3A48) : const Color(0xFF84BCD4),
    storm ? const Color(0xFF5D6B78) : const Color(0xFFFCE7BF),
  );
  if (stage == 2) {
    _glow(c, const Offset(980, 140), 260, const Color(0xFFFFF0B0), 0.8);
    c.drawCircle(const Offset(980, 140), 48, _fill(const Color(0xFFFFF4C6)));
  }
  if (stage == 0) {
    _hills(c, 430, 120, 0.5, const Color(0xFFB98566), m, 1);
    _dune(c, 470, 10, 0.6, const Color(0xFFDDBC88));
  }
  if (stage == 2) {
    c.drawPath(
      Path()
        ..moveTo(260, 720)
        ..lineTo(560, 330)
        ..lineTo(640, 360)
        ..lineTo(720, 320)
        ..lineTo(1040, 720)
        ..close(),
      _fill(const Color(0xFF8F7A62)),
    );
  }
  if (storm) {
    final random = Random(5);
    for (var i = 0; i < 140; i++) {
      final x = random.nextDouble() * 1400;
      final y = (random.nextDouble() * 720 + m.t * 900) % 720;
      c.drawLine(
        Offset(x - y * 0.18, y),
        Offset(x - y * 0.18 - 8, y + 34),
        _line(const Color(0x88D6E2EC), 2),
      );
    }
  }
  final float = storm ? 10 * sin(m.t * 1.3) : 0.0;
  final tilt = storm ? 0.03 * sin(m.t * 1.1) : 0.0;
  final at = switch (stage) {
    0 => const Offset(640, 560),
    1 => Offset(640, 470 + float),
    _ => const Offset(640, 350),
  };
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..rotate(tilt)
    ..scale(stage == 2 ? 0.55 : 1);
  // The hull, plank by plank while it is being built.
  final built = stage == 0 ? m.share(0, 0.8) : 1.0;
  const hull = Color(0xFF7A5232);
  for (var i = 0; i < 6; i++) {
    if (i / 6 > built) break;
    final y = -20.0 - i * 22;
    final half = 300 - i * 6.0;
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(-half + (5 - i) * 14, y - 20, half - (5 - i) * 14, y),
        const Radius.circular(10),
      ),
      _fill(i.isEven ? hull : const Color(0xFF8A6040)),
    );
  }
  if (built >= 1) {
    c
      ..drawRect(
        const Rect.fromLTWH(-150, -220, 300, 80),
        _fill(const Color(0xFF9A6E46)),
      )
      ..drawPath(
        Path()
          ..moveTo(-180, -220)
          ..lineTo(0, -290)
          ..lineTo(180, -220)
          ..close(),
        _fill(const Color(0xFF6B4527)),
      );
    for (var i = 0; i < 4; i++) {
      c.drawRect(
        Rect.fromLTWH(-120 + i * 70.0, -200, 30, 30),
        _fill(const Color(0xFFE9CF95).withValues(alpha: storm ? 0.9 : 0.5)),
      );
    }
  } else {
    for (var i = 0; i < 5; i++) {
      c.drawLine(
        Offset(-240 + i * 120.0, -20),
        Offset(-240 + i * 120.0, -170),
        _line(const Color(0xFF8A6040), 10),
      );
    }
  }
  c.restore();
  if (stage > 0) {
    final level = stage == 1 ? 520.0 : 560 + 60 * m.share(0, 1);
    void waves(double y, double h, Color color) {
      final path = Path()..moveTo(0, 720);
      for (var x = 0.0; x <= 1280; x += 16) {
        path.lineTo(x, y + h * sin(x / 60 + m.t * 1.6 + y));
      }
      c.drawPath(
        path
          ..lineTo(1280, 720)
          ..close(),
        _fill(color),
      );
    }

    waves(
      level,
      storm ? 14 : 5,
      storm ? const Color(0xFF3E5E74) : const Color(0xFF5FA6BE),
    );
    waves(
      level + 70,
      storm ? 18 : 6,
      storm ? const Color(0xFF2C4A60) : const Color(0xFF3F86A2),
    );
  }
  if (stage == 2) {
    _bird(c, m, Offset(420 + 30 * sin(m.t * 0.5), 210), 0.55);
  }
};

/// The Nile among reeds, and a basket that floats down it.
void river(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 380, 40, 1.4, const Color(0xFFCDA27C), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 380, 1280, 340), const [
    Color(0xFF6FB4C8),
    Color(0xFF2F6E8C),
  ]);
  for (var i = 0; i < 12; i++) {
    final y = 410.0 + i * 26;
    c.drawLine(
      Offset((i * 137 + m.t * 40) % 1400 - 100, y),
      Offset((i * 137 + m.t * 40) % 1400 - 40, y),
      _line(const Color(0x55FFFFFF), 3),
    );
  }
  final x = 1060 - 620 * m.share(0, 1);
  final bob = 5 * sin(m.t * 1.6);
  c
    ..save()
    ..translate(x, 520 + bob)
    ..drawOval(
      const Rect.fromLTWH(-90, -36, 180, 60),
      _fill(const Color(0xFFB98955)),
    )
    ..drawArc(
      const Rect.fromLTWH(-90, -60, 180, 60),
      pi,
      pi,
      false,
      _line(const Color(0xFF946A3E), 6),
    );
  for (var i = -3; i <= 3; i++) {
    c.drawLine(
      Offset(i * 24.0, -30),
      Offset(i * 24.0, 20),
      _line(const Color(0xFF946A3E), 3),
    );
  }
  c.restore();
  // Reeds at the near bank.
  for (var i = 0; i < 26; i++) {
    final foot = Offset(i * 52.0 + (i.isEven ? 0 : 20), 730);
    final h = 150.0 + (i * 37) % 70;
    final sway = sin(m.t * 1.2 + i) * 8;
    c.drawPath(
      Path()
        ..moveTo(foot.dx, foot.dy)
        ..quadraticBezierTo(
          foot.dx + sway,
          foot.dy - h / 2,
          foot.dx + sway * 2,
          foot.dy - h,
        ),
      _line(const Color(0xFF4C7A3E), 7),
    );
    c.drawOval(
      Rect.fromCenter(
        center: Offset(foot.dx + sway * 2, foot.dy - h),
        width: 12,
        height: 36,
      ),
      _fill(const Color(0xFF7A5A32)),
    );
  }
}

/// The sea parted: two walls of water and a dry way, with footprints over it.
void seaSplit(Canvas c, Moment m) {
  _sky(c, const Color(0xFF4D5F94), const Color(0xFFF6B98C));
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 220), m.t, 20, alpha: 0.6);
  final open = m.share(0, 0.35);
  final gap = 40 + 230 * open;
  _gradient(c, const Rect.fromLTWH(0, 380, 1280, 340), const [
    Color(0xFFE6C996),
    Color(0xFFCDA878),
  ]);
  for (final side in const [-1.0, 1.0]) {
    final inner = 640 + side * gap;
    final path = Path()
      ..moveTo(side < 0 ? 0 : 1280, 720)
      ..lineTo(side < 0 ? 0 : 1280, 330)
      ..lineTo(inner + side * 60, 330);
    for (var y = 330.0; y <= 720; y += 20) {
      path.lineTo(
        inner + side * (8 * sin(y / 30 + m.t * 2)) + side * (720 - y) * 0.25,
        y,
      );
    }
    path.close();
    c.drawPath(
      path,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF6FB4C8), Color(0xFF1F4E6C)],
        ).createShader(const Rect.fromLTWH(0, 330, 1280, 390)),
    );
    for (var y = 350.0; y < 720; y += 45) {
      c.drawLine(
        Offset(inner + side * (30 + (720 - y) * 0.25), y),
        Offset(inner + side * (90 + (720 - y) * 0.25), y + 6),
        _line(const Color(0x55FFFFFF), 3),
      );
    }
  }
  _footprints(
    c,
    const Offset(640, 720),
    const Offset(640, 420),
    m.share(0.35, 1),
    const Color(0x66704A2A),
  );
}

/// Deep water in the dark, and the great fish going through it.
void whale(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF14324A),
    Color(0xFF050E18),
  ]);
  // Three darknesses: the night, the sea and the fish.
  for (var i = 0; i < 3; i++) {
    c.drawRect(
      Rect.fromLTWH(0, i * 240.0, 1280, 240),
      _fill(Color.fromARGB(30 + i * 30, 0, 0, 0)),
    );
  }
  final random = Random(4);
  for (var i = 0; i < 30; i++) {
    final x = random.nextDouble() * 1280;
    final y = (random.nextDouble() * 720 - m.t * 25) % 720;
    c.drawCircle(
      Offset(x, y),
      3 + random.nextDouble() * 4,
      _line(const Color(0x445FA6BE), 2),
    );
  }
  final x = 1000 - 600 * m.share(0, 1);
  final y = 380 + 18 * sin(m.t * 0.8);
  c
    ..save()
    ..translate(x, y)
    ..drawPath(
      Path()
        ..moveTo(-260, 0)
        ..quadraticBezierTo(-200, -120, 60, -110)
        ..quadraticBezierTo(220, -100, 300, -20)
        ..lineTo(400, -90)
        ..quadraticBezierTo(380, 0, 400, 90)
        ..lineTo(300, 20)
        ..quadraticBezierTo(200, 110, 0, 100)
        ..quadraticBezierTo(-220, 90, -260, 0)
        ..close(),
      _fill(const Color(0xFF2B4A63)),
    )
    ..drawPath(
      Path()
        ..moveTo(-250, 20)
        ..quadraticBezierTo(-100, 90, 120, 70),
      _line(const Color(0xFF3D6582), 6),
    )
    ..drawCircle(const Offset(-180, -30), 9, _fill(const Color(0xFF9CC6DC)))
    ..restore();
  // A small light within: the call from the darkness.
  final call = m.share(0.4, 0.7);
  _glow(c, Offset(x + 40, y), 90 * call, const Color(0xFFFFF0B8), 0.7 * call);
}

/// A bare shore after the sea, where a gourd vine grows and shades.
void shore(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _glow(c, const Offset(1050, 120), 200, const Color(0xFFFFF0B0), 0.8);
  _gradient(c, const Rect.fromLTWH(0, 360, 1280, 120), const [
    Color(0xFF6FB4C8),
    Color(0xFF3F86A2),
  ]);
  c.drawPath(
    Path()
      ..moveTo(0, 470)
      ..quadraticBezierTo(640, 420, 1280, 480)
      ..lineTo(1280, 720)
      ..lineTo(0, 720)
      ..close(),
    _fill(const Color(0xFFE6CD9C)),
  );
  final grow = m.share(0.05, 0.8);
  final random = Random(9);
  for (var i = 0; i < 14; i++) {
    final at = Offset(
      460 + random.nextDouble() * 360,
      600 - random.nextDouble() * 120 * grow,
    );
    if (i / 14 > grow) break;
    c.drawOval(
      Rect.fromCenter(center: at, width: 120, height: 70),
      _fill(i.isEven ? const Color(0xFF5E9460) : const Color(0xFF4C8550)),
    );
  }
  for (var i = 0; i < 3; i++) {
    if (grow < 0.6 + i * 0.1) break;
    c.drawOval(
      Rect.fromCenter(
        center: Offset(560 + i * 90.0, 640),
        width: 70,
        height: 46,
      ),
      _fill(const Color(0xFFD9B44A)),
    );
  }
}

// ── Peoples and their towns ───────────────────────────────────────────────

/// A town of the plain. At [night] its lamps are lit; [stones] fall on it
/// and it is turned over; [shaken], it trembles and goes dark.
Scene town({bool night = false, bool stones = false, bool shaken = false}) =>
    (c, m) {
      final dark = stones || shaken ? m.share(0.1, 0.6) : 0.0;
      _sky(
        c,
        Color.lerp(
          night ? const Color(0xFF14284A) : const Color(0xFF84BCD4),
          const Color(0xFF3A2320),
          dark,
        )!,
        Color.lerp(
          night ? const Color(0xFF6A5A7A) : const Color(0xFFFCE7BF),
          const Color(0xFF7A4A34),
          dark,
        )!,
      );
      if (night) _stars(c, const Rect.fromLTWH(0, 0, 1280, 300), m.t, 40);
      _hills(c, 430, 60, 1.1, const Color(0xFFB49C8E), m, night ? 0.4 : 1);
      final quake = shaken ? 7 * sin(m.t * 40) * m.share(0.1, 0.5) : 0.0;
      final sink = stones ? m.share(0.55, 0.95) : 0.0;
      _gradient(c, const Rect.fromLTWH(0, 470, 1280, 250), const [
        Color(0xFFD8B98A),
        Color(0xFFB89466),
      ]);
      // Its highest made its lowest: the houses go down into the ground.
      c
        ..save()
        ..clipRect(const Rect.fromLTWH(0, 0, 1280, 500))
        ..translate(quake, 240 * sink);
      final random = Random(21);
      for (var i = 0; i < 11; i++) {
        final w = 90.0 + random.nextDouble() * 60;
        final h = 80.0 + random.nextDouble() * 110;
        final x = 40.0 + i * 112;
        final top = 500 - h;
        c.drawRect(
          Rect.fromLTWH(x, top, w, h),
          _fill(
            Color.lerp(
              const Color(0xFFDCC096),
              const Color(0xFFB9966C),
              random.nextDouble(),
            )!,
          ),
        );
        c.drawRect(
          Rect.fromLTWH(x + w / 2 - 12, 500 - 40, 24, 40),
          _fill(const Color(0xFF6B4A30)),
        );
        if (night || random.nextBool()) {
          c.drawRect(
            Rect.fromLTWH(x + 16, top + 20, 16, 18),
            _fill(night ? const Color(0xDDF2CE7E) : const Color(0xFF7A5636)),
          );
        }
      }
      c.restore();
      if (stones) {
        final fall = m.share(0.1, 0.9);
        final r = Random(8);
        for (var i = 0; i < 40; i++) {
          final x = r.nextDouble() * 1280;
          final y = (r.nextDouble() * 400 + fall * 900) % 760 - 40;
          if (r.nextDouble() > fall * 1.4) continue;
          c.drawCircle(Offset(x, y), 7, _fill(const Color(0xFF5A3A2A)));
          c.drawLine(
            Offset(x, y),
            Offset(x + 6, y - 30),
            _line(const Color(0x66E0582A), 4),
          );
        }
      }
      if (dark > 0) {
        c.drawRect(
          Offset.zero & filmSize,
          _fill(Color.fromARGB((90 * dark).round(), 20, 10, 10)),
        );
      }
    };

/// Tall buildings of pillars among the dunes; a [storm] cloud rolls in over
/// them and the wind drives the sand.
Scene towers({bool storm = false}) => (c, m) {
  final dark = storm ? m.share(0, 0.5) : 0.0;
  _sky(
    c,
    Color.lerp(const Color(0xFF84BCD4), const Color(0xFF4A3A3A), dark)!,
    Color.lerp(const Color(0xFFFCE7BF), const Color(0xFFB07A50), dark)!,
  );
  _dune(c, 440, 18, 0.4, const Color(0xFFEACF9F));
  for (final (x, w, h) in const [
    (180.0, 130.0, 300.0),
    (360.0, 170.0, 380.0),
    (580.0, 150.0, 330.0),
    (780.0, 190.0, 410.0),
    (1010.0, 140.0, 300.0),
  ]) {
    const base = 520.0;
    c.drawRect(
      Rect.fromLTWH(x, base - h, w, h),
      _fill(const Color(0xFFD9B98A)),
    );
    c.drawRect(
      Rect.fromLTWH(x - 10, base - h - 18, w + 20, 18),
      _fill(const Color(0xFFC4A274)),
    );
    for (var px = x + 14; px < x + w - 10; px += 30) {
      c.drawRect(
        Rect.fromLTWH(px, base - h + 20, 12, h - 20),
        _fill(const Color(0xFFBF9C6E)),
      );
    }
  }
  _dune(c, 520, 14, 1.4, const Color(0xFFE0C08E));
  _dune(c, 640, 10, 2.2, const Color(0xFFD2AE7C));
  if (storm) {
    final come = m.share(0, 0.6);
    for (var i = 0; i < 7; i++) {
      c.drawCircle(
        Offset(1400 - 700 * come + i * 120 - 300, 120 + (i % 3) * 40),
        120 + (i % 2) * 40,
        _fill(const Color(0xFF3A2E30).withValues(alpha: 0.85)),
      );
    }
    final blow = m.share(0.4, 1);
    final r = Random(6);
    for (var i = 0; i < 90; i++) {
      final y = r.nextDouble() * 700;
      final x = (r.nextDouble() * 1400 - m.t * 900) % 1400;
      if (r.nextDouble() > blow) continue;
      c.drawLine(
        Offset(x, y),
        Offset(x + 70, y - 6),
        _line(const Color(0x88E6C99A), 3),
      );
    }
  }
};

/// Houses cut into the cliffs, the people's pride. A she-[camel] stands
/// before them; at [dusk] the light goes; [shaken], a cry passes over them.
Scene rockHouses({
  bool camel = false,
  bool dusk = false,
  bool shaken = false,
}) => (c, m) {
  final dark = shaken ? m.share(0.15, 0.6) : (dusk ? 0.5 : 0.0);
  _sky(
    c,
    Color.lerp(const Color(0xFF84BCD4), const Color(0xFF3E3050), dark)!,
    Color.lerp(const Color(0xFFFCE7BF), const Color(0xFFD9825A), dark)!,
  );
  final quake = shaken ? 6 * sin(m.t * 45) * m.share(0.15, 0.45) : 0.0;
  c
    ..save()
    ..translate(quake, 0);
  for (final (left, right, top, color) in const [
    (-40.0, 520.0, 150.0, Color(0xFFC7895E)),
    (700.0, 1320.0, 120.0, Color(0xFFBC7E55)),
  ]) {
    c.drawPath(
      Path()
        ..moveTo(left, 560)
        ..lineTo(left + 40, top + 40)
        ..quadraticBezierTo((left + right) / 2, top - 40, right - 40, top + 30)
        ..lineTo(right, 560)
        ..close(),
      _fill(color),
    );
    for (var i = 0; i < 2; i++) {
      final cx = left + (right - left) * (0.32 + i * 0.36);
      final door = Rect.fromCenter(
        center: Offset(cx, 430),
        width: 90,
        height: 150,
      );
      c
        ..drawRect(door.inflate(18), _fill(const Color(0xFFD9A57A)))
        ..drawPath(
          Path()
            ..moveTo(door.left - 30, door.top - 18)
            ..lineTo(door.center.dx, door.top - 60)
            ..lineTo(door.right + 30, door.top - 18)
            ..close(),
          _fill(const Color(0xFFD9A57A)),
        )
        ..drawRect(door, _fill(const Color(0xFF4A2C20)));
    }
  }
  c.restore();
  _gradient(c, const Rect.fromLTWH(0, 540, 1280, 180), const [
    Color(0xFFEACF9F),
    Color(0xFFCFAC78),
  ]);
  if (camel) _camel(c, const Offset(640, 640), 1.3, m.t * 0.3);
  if (dark > 0 && shaken) {
    c.drawRect(
      Offset.zero & filmSize,
      _fill(Color.fromARGB((110 * dark).round(), 20, 10, 20)),
    );
  }
};

/// A great fire; when it is [cool], its flames turn to leaves and flowers.
Scene fire({bool cool = false}) => (c, m) {
  _sky(c, const Color(0xFF3A2A40), const Color(0xFF9A5A40));
  _gradient(c, const Rect.fromLTWH(0, 520, 1280, 200), const [
    Color(0xFF6A4A38),
    Color(0xFF4A3428),
  ]);
  final green = cool ? m.share(0.3, 0.8) : 0.0;
  _glow(
    c,
    const Offset(640, 400),
    420,
    Color.lerp(const Color(0xFFFF8A3A), const Color(0xFFBFE6A8), green)!,
    0.7,
  );
  final random = Random(3);
  for (var i = 0; i < 16; i++) {
    final x = 420 + i * 29.0 + random.nextDouble() * 10;
    final h = 160 + random.nextDouble() * 160;
    final flick = sin(m.t * 6 + i) * 14 * (1 - green);
    c.drawPath(
      Path()
        ..moveTo(x - 40, 560)
        ..quadraticBezierTo(x - 30 + flick, 560 - h * 0.6, x + flick, 560 - h)
        ..quadraticBezierTo(x + 30 + flick, 560 - h * 0.6, x + 40, 560)
        ..close(),
      _fill(
        Color.lerp(
          i.isEven ? const Color(0xFFF2803A) : const Color(0xFFF6C24A),
          i.isEven ? const Color(0xFF5E9C5A) : const Color(0xFF7FB870),
          green,
        )!,
      ),
    );
  }
  if (green > 0.5) {
    for (var i = 0; i < 18; i++) {
      c.drawCircle(
        Offset(
          430 + random.nextDouble() * 420,
          400 + random.nextDouble() * 150,
        ),
        7,
        _fill(
          (i.isEven ? const Color(0xFFFFFFFF) : const Color(0xFFF2B7A2))
              .withValues(alpha: (green - 0.5) * 2),
        ),
      );
    }
  }
  // Logs.
  for (final angle in const [-0.25, 0.25]) {
    c
      ..save()
      ..translate(640, 575)
      ..rotate(angle)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-260, -14, 520, 28),
          const Radius.circular(14),
        ),
        _fill(const Color(0xFF4A2C1C)),
      )
      ..restore();
  }
};

// ── Signs ─────────────────────────────────────────────────────────────────

/// Eleven stars, the sun and the moon in the night; [bowed], they come down
/// low and bow.
Scene elevenStars({bool bowed = false}) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF0E1A36),
    Color(0xFF3A3E6A),
  ]);
  _stars(c, Offset.zero & filmSize, m.t, 30, alpha: 0.4);
  final down = bowed ? m.share(0.1, 0.7) : 0.0;
  for (var i = 0; i < 11; i++) {
    final a = pi * (0.1 + 0.8 * i / 10);
    final at = Offset(640 - 470 * cos(a), 420 - 260 * sin(a) + 160 * down);
    final shown = m.share(0.02 + i * 0.03, 0.08 + i * 0.03);
    _glow(c, at, 40, const Color(0xFFFFF0B8), 0.6 * shown);
    _star(c, at, 14 * shown, const Color(0xFFF6E3A8));
  }
  final sun = Offset(500, 240 + 200 * down);
  final moon = Offset(780, 240 + 200 * down);
  _glow(c, sun, 120, const Color(0xFFFFC870), 0.7);
  c.drawCircle(sun, 46, _fill(const Color(0xFFFFD27A)));
  _crescent(c, moon, 40);
  _gradient(c, const Rect.fromLTWH(0, 620, 1280, 100), const [
    Color(0xFF2A2A44),
    Color(0xFF1A1A30),
  ]);
};

/// The mountain by night, and a fire on its side that calls.
void mountainFire(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF14284A),
    Color(0xFF4A4A6E),
  ]);
  _stars(c, const Rect.fromLTWH(0, 0, 1280, 300), m.t, 50);
  c.drawPath(
    Path()
      ..moveTo(120, 720)
      ..lineTo(560, 200)
      ..lineTo(640, 230)
      ..lineTo(720, 170)
      ..lineTo(1180, 720)
      ..close(),
    _fill(const Color(0xFF3A3448)),
  );
  _dune(c, 600, 12, 1, const Color(0xFF5A4A50));
  final glow = 0.85 + 0.15 * sin(m.t * 5);
  const at = Offset(760, 330);
  _glow(c, at, 180 * glow, const Color(0xFFFFB050), 0.8);
  for (var i = -2; i <= 2; i++) {
    final h = 50 - i.abs() * 12.0 + sin(m.t * 7 + i) * 6;
    c.drawPath(
      Path()
        ..moveTo(at.dx + i * 14 - 12, at.dy + 20)
        ..quadraticBezierTo(
          at.dx + i * 14,
          at.dy - h,
          at.dx + i * 14 + 12,
          at.dy + 20,
        )
        ..close(),
      _fill(i.isEven ? const Color(0xFFFFC85A) : const Color(0xFFF2803A)),
    );
  }
  _footprints(
    c,
    const Offset(380, 720),
    const Offset(700, 380),
    m.share(0.2, 0.9),
    const Color(0x66E9CF95),
  );
}

/// Mountains, and birds that circle over them.
void mountainBirds(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 420, 230, 0.4, const Color(0xFF9A8670), m, 1);
  _hills(c, 500, 120, 2.0, const Color(0xFF8A7660), m, 1);
  _dune(c, 600, 10, 1, const Color(0xFFCDB08A));
  for (var i = 0; i < 9; i++) {
    final a = m.t * 0.5 + i * 2 * pi / 9;
    _bird(
      c,
      m,
      Offset(640 + 400 * cos(a), 220 + 100 * sin(a)),
      0.62,
      left: sin(a) > 0,
    );
  }
}

/// A valley where a line of ants hurries home to its nest.
void ants(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _hills(c, 300, 110, 1.2, const Color(0xFFB98566), m, 1);
  _gradient(c, const Rect.fromLTWH(0, 300, 1280, 420), const [
    Color(0xFFE0C08E),
    Color(0xFFC9A472),
  ]);
  // The nest.
  c
    ..drawOval(
      const Rect.fromLTWH(170, 470, 240, 120),
      _fill(const Color(0xFFB58E5E)),
    )
    ..drawOval(
      const Rect.fromLTWH(262, 515, 56, 30),
      _fill(const Color(0xFF3A2418)),
    );
  final path = Path()
    ..moveTo(1300, 560)
    ..quadraticBezierTo(900, 420, 640, 600)
    ..quadraticBezierTo(470, 700, 290, 530);
  final metric = path.computeMetrics().first;
  for (var i = 0; i < 34; i++) {
    final d = (i * 38 + m.t * 60) % metric.length;
    final tangent = metric.getTangentForOffset(d)!;
    c
      ..save()
      ..translate(tangent.position.dx, tangent.position.dy)
      ..rotate(-tangent.angle + pi);
    for (final (x, r) in const [(-9.0, 5.0), (0.0, 3.5), (8.0, 4.5)]) {
      c.drawCircle(Offset(x, 0), r, _fill(const Color(0xFF2A1A12)));
    }
    c.restore();
  }
}

/// A mihrab, its lamp, and fruit set down before it.
Scene mihrab({bool night = false}) => (c, m) {
  _gradient(
    c,
    Offset.zero & filmSize,
    night
        ? const [Color(0xFF3A3448), Color(0xFF5A4A58)]
        : const [Color(0xFFE2C294), Color(0xFFC99E6C)],
  );
  const niche = Rect.fromLTWH(470, 140, 340, 420);
  c
    ..drawPath(_arch(niche.inflate(26)), _fill(const Color(0xFF9A7048)))
    ..drawPath(
      _arch(niche),
      _fill(night ? const Color(0xFF2A2436) : const Color(0xFF7A5636)),
    );
  _lantern(
    c,
    const Offset(640, 260),
    0.95 + 0.05 * sin(m.t * 5),
    sin(m.t) * 0.04,
  );
  _gradient(c, const Rect.fromLTWH(0, 560, 1280, 160), const [
    Color(0xFFB88C5D),
    Color(0xFF94693F),
  ]);
  _rug(c);
  // A dish of fruit.
  c.drawOval(
    const Rect.fromLTWH(560, 580, 160, 40),
    _fill(const Color(0xFFC9A46A)),
  );
  for (final (x, y, color) in const [
    (600.0, 580.0, Color(0xFFD9573A)),
    (640.0, 570.0, Color(0xFFE2A13E)),
    (680.0, 582.0, Color(0xFF7FB870)),
    (620.0, 560.0, Color(0xFF8A3A6A)),
    (660.0, 556.0, Color(0xFFD9573A)),
  ]) {
    c.drawCircle(Offset(x, y), 20, _fill(color));
  }
};

/// A shirt, laid out; when [seen], light comes from it.
Prop _shirt({bool seen = false}) => (c, m) {
  if (seen) {
    _glow(
      c,
      const Offset(0, -120),
      260,
      const Color(0xFFFFF0B8),
      0.8 * m.share(0.2, 0.6),
    );
  }
  _shadow(c, 140);
  c.drawPath(
    Path()
      ..moveTo(-70, -230)
      ..lineTo(-150, -190)
      ..lineTo(-120, -130)
      ..lineTo(-80, -150)
      ..lineTo(-80, 0)
      ..lineTo(80, 0)
      ..lineTo(80, -150)
      ..lineTo(120, -130)
      ..lineTo(150, -190)
      ..lineTo(70, -230)
      ..quadraticBezierTo(0, -200, -70, -230)
      ..close(),
    _fill(const Color(0xFFF3EBDA)),
  );
  c.drawLine(
    const Offset(0, -210),
    const Offset(0, -150),
    _line(const Color(0xFFD9CBB0), 4),
  );
};

/// A balance, its two pans even.
void _scales(Canvas c, Moment m) {
  _shadow(c, 120);
  final tip = 0.12 * sin(m.t * 1.5) * (1 - m.share(0.2, 0.7));
  c
    ..drawRect(
      const Rect.fromLTWH(-8, -260, 16, 260),
      _fill(const Color(0xFF8A6040)),
    )
    ..drawRect(
      const Rect.fromLTWH(-60, -12, 120, 12),
      _fill(const Color(0xFF6B4527)),
    )
    ..save()
    ..translate(0, -250)
    ..rotate(tip)
    ..drawLine(
      const Offset(-180, 0),
      const Offset(180, 0),
      _line(const Color(0xFF6B4527), 10),
    );
  for (final side in const [-1.0, 1.0]) {
    c
      ..save()
      ..translate(side * 170, 0)
      ..rotate(-tip)
      ..drawLine(
        Offset.zero,
        const Offset(-50, 110),
        _line(const Color(0xFF9A7A4A), 3),
      )
      ..drawLine(
        Offset.zero,
        const Offset(50, 110),
        _line(const Color(0xFF9A7A4A), 3),
      )
      ..drawArc(
        const Rect.fromLTWH(-70, 80, 140, 60),
        0,
        pi,
        true,
        _fill(const Color(0xFFC9A46A)),
      )
      ..restore();
  }
  c.restore();
}

/// A staff standing, eaten from below until it falls.
void _staff(Canvas c, Moment m) {
  final fall = m.share(0.6, 0.85);
  _shadow(c, 60);
  c
    ..save()
    ..rotate(fall * pi / 2.2)
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-8, -330, 16, 330),
        const Radius.circular(8),
      ),
      _fill(const Color(0xFF7A5232)),
    )
    ..drawArc(
      const Rect.fromLTWH(-8, -370, 70, 70),
      pi,
      pi,
      false,
      _line(const Color(0xFF7A5232), 16),
    )
    ..restore();
  if (fall == 0) {
    final r = Random(2);
    for (var i = 0; i < 8; i++) {
      c.drawCircle(
        Offset(
          -14 + r.nextDouble() * 28,
          -r.nextDouble() * 40 * m.share(0, 0.6),
        ),
        3,
        _fill(const Color(0xFFE8D8B8)),
      );
    }
  }
}

/// Water that springs from the ground where it was struck.
void _spring(Canvas c, Moment m) {
  final up = m.share(0.15, 0.5);
  c.drawOval(
    Rect.fromCenter(
      center: Offset.zero,
      width: 120 + 260 * up,
      height: 30 + 50 * up,
    ),
    _fill(const Color(0xFF5FA6BE)),
  );
  for (var i = 0; i < 9; i++) {
    final a = -pi / 2 + (i - 4) * 0.16;
    final h = (260 + 40 * sin(m.t * 6 + i)) * up;
    c.drawLine(
      Offset.zero,
      Offset(cos(a) * h * 0.6, sin(a) * h),
      _line(const Color(0xCCBFE3F0), 9),
    );
  }
}

/// A palm heavy with dates, and a stream below it.
void _palmAndStream(Canvas c, Moment m) {
  c.drawPath(
    Path()
      ..moveTo(-640, 60)
      ..quadraticBezierTo(-200, 10, 0, 40)
      ..quadraticBezierTo(300, 70, 640, 30)
      ..lineTo(640, 80)
      ..quadraticBezierTo(300, 120, 0, 90)
      ..quadraticBezierTo(-200, 60, -640, 110)
      ..close(),
    _fill(const Color(0xFF6FB4C8)),
  );
  _palm(c, const Offset(-60, 0), 360, sin(m.t * 1.1) * 0.04);
  for (var i = 0; i < 6; i++) {
    c.drawCircle(
      Offset(-30 + (i % 3) * 14.0, -330 + (i ~/ 3) * 14.0),
      8,
      _fill(const Color(0xFF9A4A26)),
    );
  }
}

/// A cradle, rocking gently.
void _cradle(Canvas c, Moment m) {
  _shadow(c, 150);
  c
    ..save()
    ..translate(0, -60)
    ..rotate(0.06 * sin(m.t * 1.4))
    ..drawArc(
      const Rect.fromLTWH(-170, -60, 340, 120),
      0,
      pi,
      false,
      _line(const Color(0xFF7A5232), 14),
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-130, -90, 260, 90),
        const Radius.circular(30),
      ),
      _fill(const Color(0xFFB98955)),
    )
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-110, -110, 220, 40),
        const Radius.circular(20),
      ),
      _fill(const Color(0xFFF3EBDA)),
    )
    ..restore();
  _glow(c, const Offset(0, -140), 160, const Color(0xFFFFF0B8), 0.4);
}

/// Behind a wall, a small barred window and the moon beyond it.
void prison(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF4A4452),
    Color(0xFF34303C),
  ]);
  final r = Random(13);
  for (var y = 0.0; y < 720; y += 60) {
    for (var x = (y / 60).floor().isEven ? 0.0 : -60.0; x < 1280; x += 120) {
      c.drawRect(
        Rect.fromLTWH(x + 3, y + 3, 114, 54),
        _fill(
          Color.lerp(
            const Color(0xFF55505E),
            const Color(0xFF4A4554),
            r.nextDouble(),
          )!,
        ),
      );
    }
  }
  const window = Rect.fromLTWH(560, 150, 160, 160);
  c.drawRect(window.inflate(14), _fill(const Color(0xFF2E2A34)));
  _gradient(c, window, const [Color(0xFF14284A), Color(0xFF47688F)]);
  _crescent(c, const Offset(660, 210), 30);
  for (var i = 1; i < 4; i++) {
    c.drawLine(
      Offset(window.left + i * 40, window.top),
      Offset(window.left + i * 40, window.bottom),
      _line(const Color(0xFF2A2630), 9),
    );
  }
  c.drawPath(
    Path()
      ..moveTo(window.left, window.bottom)
      ..lineTo(window.right, window.bottom)
      ..lineTo(window.right + 220, 720)
      ..lineTo(window.left - 220, 720)
      ..close(),
    _fill(const Color(0x22BCD0F0)),
  );
}

/// Ears of wheat ripening, and a full storehouse.
void harvest(Canvas c, Moment m) {
  _sky(c, const Color(0xFF84BCD4), const Color(0xFFFCE7BF));
  _gradient(c, const Rect.fromLTWH(0, 440, 1280, 280), const [
    Color(0xFFE2C070),
    Color(0xFFC9A04E),
  ]);
  // The storehouse.
  c
    ..drawRect(
      const Rect.fromLTWH(860, 230, 320, 230),
      _fill(const Color(0xFFD9B98A)),
    )
    ..drawPath(
      Path()
        ..moveTo(840, 240)
        ..quadraticBezierTo(1020, 120, 1200, 240)
        ..close(),
      _fill(const Color(0xFFC4A274)),
    )
    ..drawRect(
      const Rect.fromLTWH(990, 360, 60, 100),
      _fill(const Color(0xFF6B4A30)),
    );
  final ripe = m.share(0, 0.7);
  for (var i = 0; i < 7; i++) {
    final x = 110.0 + i * 100;
    final sway = sin(m.t * 1.2 + i) * 6;
    final ear = Color.lerp(
      const Color(0xFF8DBE5A),
      const Color(0xFFE8B84A),
      ripe,
    )!;
    c.drawPath(
      Path()
        ..moveTo(x, 620)
        ..quadraticBezierTo(x + sway, 500, x + sway * 2, 380),
      _line(const Color(0xFF9A8A3A), 6),
    );
    for (var k = 0; k < 6; k++) {
      final at = Offset(x + sway * 2 + (k.isEven ? -9 : 9), 380 + k * 18.0);
      c.drawOval(
        Rect.fromCenter(center: at, width: 16, height: 28),
        _fill(ear),
      );
    }
  }
  for (var i = 0; i < 5; i++) {
    final at = Offset(900 + i * 56.0, 600 - (i % 2) * 20.0);
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: at, width: 60, height: 74),
        const Radius.circular(20),
      ),
      _fill(const Color(0xFFCFB27E)),
    );
  }
}
