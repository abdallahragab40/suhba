import 'dart:math';

import 'package:flutter/material.dart';

/// A short animated film of a Companion's summary, drawn in code: [paintFilm]
/// draws the picture at any moment, so a film can play in the app or be
/// written to a video (see render_film.dart).
///
/// The Prophet ﷺ and the Companions are never drawn: places, light and
/// footprints stand for them. The grandfather and the two children are
/// invented, and live today: nobody may take them for the people of the story,
/// so the grandfather is off the screen while a Companion is described.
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
}

class Shot {
  const Shot(this.start, this.scene);
  final double start;
  final Scene scene;
}

class Caption {
  const Caption(this.start, this.end, this.text);
  final double start;
  final double end;
  final String text;
}

void paintFilm(
  Canvas c,
  double t, {
  required List<Shot> shots,
  required double length,
  required List<Caption> captions,
}) {
  const fade = 0.7;
  c.drawRect(Offset.zero & filmSize, _fill(const Color(0xFF0F221C)));
  for (var i = 0; i < shots.length; i++) {
    final start = shots[i].start;
    final end = i + 1 < shots.length ? shots[i + 1].start : length;
    if (t < start || t >= end + fade) continue;
    final alpha = i == 0 ? 1.0 : ((t - start) / fade).clamp(0.0, 1.0);
    final moment = Moment(t - start, end - start);
    // A slow push in keeps a still picture alive.
    final zoom = 1 + 0.045 * (moment.t / moment.length);
    c
      ..saveLayer(
        Offset.zero & filmSize,
        Paint()..color = Colors.white.withValues(alpha: alpha),
      )
      ..translate(640, 360)
      ..scale(zoom)
      ..translate(-640, -360);
    shots[i].scene(c, moment);
    c.restore();
  }
  for (final caption in captions) {
    if (t < caption.start || t >= caption.end) continue;
    _caption(c, caption.text);
  }
  final out = ((length - t) / 0.8).clamp(0.0, 1.0);
  if (out < 1) {
    c.drawRect(
      Offset.zero & filmSize,
      _fill(const Color(0xFF0F221C).withValues(alpha: 1 - out)),
    );
  }
}

// ── Scenes ────────────────────────────────────────────────────────────────

/// The title, with nobody in it.
Scene title(String name) => (c, m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1B4A3A),
    Color(0xFF12352A),
  ]);
  _border(c, dark: true);
  final glow = 0.9 + 0.1 * sin(m.t * 5);
  _lantern(c, const Offset(250, 220), glow, sin(m.t) * 0.04);
  _lantern(c, const Offset(1030, 220), glow, sin(m.t + 1) * 0.04);
  _text(
    c,
    name,
    const Offset(640, 350),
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
  // The Ka'bah, as a plain covered cube.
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
  // Footprints come from the right (Makkah) and later go on to the left.
  final sand = lit(0xFFB98F5E, 0xFF38354F);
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

void ending(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1B4A3A),
    Color(0xFF12352A),
  ]);
  _border(c, dark: true);
  _text(
    c,
    'صُحبة',
    const Offset(640, 300),
    110,
    const Color(0xFFE9CF95),
    bold: true,
  );
  _text(
    c,
    'الصوت مولّد بالحاسوب، والجدّ وحفيداه من الخيال',
    const Offset(640, 420),
    28,
    const Color(0xFFCFDAD3),
  );
}

// ── People ────────────────────────────────────────────────────────────────

const _skin = Color(0xFFDDAA80);
const _skinShade = Color(0xFFC58F66);

bool _blinks(double t, double at) => (t + at) % 3.7 < 0.13;

void _grandfather(Canvas c, Offset at, Moment m, {required double breath}) {
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..scale(1.12);
  _shadow(c, 175);
  const trousers = Color(0xFF59616B);
  const shirt = Color(0xFFF3F1EA);
  const cardigan = Color(0xFFB5653F);
  // Crossed legs.
  c
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-150, -66, 150, 0),
        const Radius.circular(36),
      ),
      _fill(trousers),
    )
    ..drawPath(
      Path()
        ..moveTo(-120, -14)
        ..quadraticBezierTo(-10, -50, 128, -20),
      _line(const Color(0xFF434A53), 5),
    );
  // Body and cloak.
  final lift = breath * 1.6;
  final body = Path()
    ..moveTo(-60, -206 - lift)
    ..quadraticBezierTo(0, -226 - lift, 60, -206 - lift)
    ..cubicTo(104, -190, 112, -90, 120, -34)
    ..lineTo(-120, -34)
    ..cubicTo(-112, -90, -104, -190, -60, -206 - lift)
    ..close();
  c
    ..drawPath(body, _fill(cardigan))
    ..drawPath(
      Path()
        ..moveTo(-34, -214 - lift)
        ..lineTo(34, -214 - lift)
        ..lineTo(0, -104)
        ..close(),
      _fill(shirt),
    )
    ..drawLine(
      const Offset(0, -104),
      const Offset(0, -38),
      _line(const Color(0xFF8A4A2D), 4),
    );
  for (final y in const [-90.0, -68.0, -46.0]) {
    c.drawCircle(Offset(9, y), 4.5, _fill(const Color(0xFFF1D9A6)));
  }
  // One arm rests, the other speaks.
  final speak = 10 * sin(m.t * 1.9);
  _arm(
    c,
    const Offset(-84, -172),
    const Offset(-118, -100),
    const Offset(-66, -58),
  );
  _arm(
    c,
    const Offset(84, -172),
    Offset(134, -112 - speak * 0.4),
    Offset(140 + speak * 0.3, -168 - speak),
  );
  // Head.
  final nod = 0.02 * sin(m.t * 1.3);
  c
    ..save()
    ..translate(0, -214 - lift)
    ..rotate(nod);
  c
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-18, -16, 18, 14),
        const Radius.circular(10),
      ),
      _fill(_skinShade),
    )
    ..drawCircle(const Offset(-50, -58), 11, _fill(_skinShade))
    ..drawCircle(const Offset(50, -58), 11, _fill(_skinShade))
    ..drawOval(const Rect.fromLTRB(-50, -118, 50, -6), _fill(_skin));
  // Beard.
  const white = Color(0xFFFAF6EC);
  c.drawPath(
    Path()
      ..moveTo(-50, -66)
      ..cubicTo(-58, -10, -34, 34, 0, 38)
      ..cubicTo(34, 34, 58, -10, 50, -66)
      ..cubicTo(42, -44, 26, -40, 0, -40)
      ..cubicTo(-26, -40, -42, -44, -50, -66)
      ..close(),
    _fill(white),
  );
  for (final x in const [-22.0, 0.0, 22.0]) {
    c.drawLine(
      Offset(x, 2),
      Offset(x * 0.7, 22),
      _line(const Color(0xFFDFD8C8), 3),
    );
  }
  // Mouth under the moustache.
  c
    ..drawOval(
      Rect.fromCenter(center: const Offset(0, -24), width: 24, height: 5),
      _fill(const Color(0xFF8B4A3D)),
    )
    ..drawPath(
      Path()
        ..moveTo(0, -42)
        ..cubicTo(14, -46, 30, -36, 36, -24)
        ..cubicTo(20, -26, 10, -30, 0, -31)
        ..cubicTo(-10, -30, -20, -26, -36, -24)
        ..cubicTo(-30, -36, -14, -46, 0, -42)
        ..close(),
      _fill(const Color(0xFFEFE8D9)),
    )
    ..drawOval(const Rect.fromLTRB(-10, -62, 10, -40), _fill(_skinShade));
  _eyes(
    c,
    const Offset(0, -70),
    21,
    6.5,
    look: Offset(2.5 * sin(m.t * 0.5), 0),
    shut: _blinks(m.t, 0),
  );
  // Glasses.
  for (final s in const [-1.0, 1.0]) {
    c
      ..drawCircle(Offset(s * 21, -69), 16, _line(const Color(0xFF3B3F45), 3.5))
      ..drawLine(
        Offset(s * 37, -71),
        Offset(s * 49, -75),
        _line(const Color(0xFF3B3F45), 3.5),
      );
  }
  c.drawLine(
    const Offset(-5, -70),
    const Offset(5, -70),
    _line(const Color(0xFF3B3F45), 3.5),
  );
  for (final s in const [-1.0, 1.0]) {
    c.drawPath(
      Path()
        ..moveTo(s * 11, -89)
        ..quadraticBezierTo(s * 22, -97, s * 35, -88),
      _line(white, 7),
    );
  }
  // Cap.
  c
    ..drawPath(
      Path()
        ..moveTo(-51, -86)
        ..cubicTo(-50, -142, 50, -142, 51, -86)
        ..quadraticBezierTo(0, -104, -51, -86)
        ..close(),
      _fill(const Color(0xFFFFFCF3)),
    )
    ..drawPath(
      Path()
        ..moveTo(-50, -92)
        ..quadraticBezierTo(0, -110, 50, -92),
      _line(const Color(0xFFC9AD72), 5),
    )
    ..restore()
    ..restore();
}

void _child(
  Canvas c,
  Offset at,
  Moment m, {
  required bool girl,
  required double look,
  required double breath,
  required double blinkAt,
}) {
  final main = girl ? const Color(0xFFC96F5C) : const Color(0xFF3E7F8C);
  final shade = girl ? const Color(0xFFAB5647) : const Color(0xFF2F6571);
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..scale(0.98);
  _shadow(c, 100);
  c
    ..drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-88, -46, 88, 0),
        const Radius.circular(26),
      ),
      _fill(shade),
    )
    ..drawPath(
      Path()
        ..moveTo(-36, -124 - breath)
        ..quadraticBezierTo(0, -138 - breath, 36, -124 - breath)
        ..cubicTo(62, -110, 66, -50, 70, -22)
        ..lineTo(-70, -22)
        ..cubicTo(-66, -50, -62, -110, -36, -124 - breath)
        ..close(),
      _fill(main),
    );
  if (!girl) {
    for (final y in const [-104.0, -82.0, -60.0]) {
      c.drawLine(
        Offset(-44, y),
        Offset(44, y),
        _line(const Color(0xFFF3EBDA), 6),
      );
    }
  }
  for (final s in const [-1.0, 1.0]) {
    final path = Path()
      ..moveTo(s * 46, -98)
      ..quadraticBezierTo(s * 68, -58, s * 22, -40);
    c
      ..drawPath(path, _line(Color.lerp(main, shade, 0.5)!, 24))
      ..drawCircle(Offset(s * 17, -38), 11, _fill(_skin));
  }
  c
    ..save()
    ..translate(0, -130 - breath)
    ..rotate(look * (0.07 + 0.03 * sin(m.t * 0.9 + blinkAt)));
  if (girl) {
    // Scarf, behind and around the face.
    c
      ..drawPath(
        Path()
          ..moveTo(0, -116)
          ..cubicTo(64, -116, 66, -30, 50, 18)
          ..quadraticBezierTo(0, 40, -50, 18)
          ..cubicTo(-66, -30, -64, -116, 0, -116)
          ..close(),
        _fill(const Color(0xFFF1D9A6)),
      )
      ..drawOval(const Rect.fromLTRB(-41, -94, 41, -4), _fill(_skin))
      ..drawPath(
        Path()
          ..moveTo(-44, 2)
          ..quadraticBezierTo(0, 26, 46, -4),
        _line(const Color(0xFFDDBF83), 5),
      );
  } else {
    c
      ..drawCircle(const Offset(-46, -48), 9, _fill(_skinShade))
      ..drawCircle(const Offset(46, -48), 9, _fill(_skinShade))
      ..drawOval(const Rect.fromLTRB(-46, -102, 46, -2), _fill(_skin))
      ..drawPath(
        Path()
          ..moveTo(-48, -58)
          ..cubicTo(-58, -122, 58, -124, 48, -58)
          ..cubicTo(40, -78, 24, -84, 4, -78)
          ..cubicTo(-16, -72, -34, -82, -48, -58)
          ..close(),
        _fill(const Color(0xFF3A2A24)),
      );
  }
  _eyes(
    c,
    const Offset(0, -48),
    18,
    7.5,
    look: Offset(look * 3, -2),
    shut: _blinks(m.t, blinkAt),
  );
  for (final s in const [-1.0, 1.0]) {
    c.drawOval(
      Rect.fromCenter(center: Offset(s * 28, -31), width: 15, height: 9),
      _fill(const Color(0x55E0684F)),
    );
  }
  c
    ..drawPath(
      Path()
        ..moveTo(-10, -24)
        ..quadraticBezierTo(0, -15, 10, -24),
      _line(const Color(0xFF8B4A3D), 4),
    )
    ..restore()
    ..restore();
}

void _eyes(
  Canvas c,
  Offset at,
  double apart,
  double size, {
  required Offset look,
  required bool shut,
}) {
  for (final s in const [-1.0, 1.0]) {
    final eye = at + Offset(s * apart, 0);
    if (shut) {
      c.drawLine(
        eye - Offset(size, 0),
        eye + Offset(size, 0),
        _line(const Color(0xFF33231D), 3.5),
      );
      continue;
    }
    c
      ..drawOval(
        Rect.fromCenter(
          center: eye + look,
          width: size * 1.7,
          height: size * 2.1,
        ),
        _fill(const Color(0xFF33231D)),
      )
      ..drawCircle(
        eye + look + Offset(size * 0.3, -size * 0.4),
        size * 0.3,
        _fill(Colors.white),
      );
  }
}

void _arm(Canvas c, Offset shoulder, Offset elbow, Offset hand) {
  final way = hand - elbow;
  final palm = hand + way / way.distance * 22;
  c
    ..drawCircle(palm, 15, _fill(_skin))
    ..drawPath(
      Path()
        ..moveTo(shoulder.dx, shoulder.dy)
        ..quadraticBezierTo(elbow.dx, elbow.dy, hand.dx, hand.dy),
      _line(const Color(0xFFA3582F), 40),
    );
}

/// An open book on a stand.
void _book(Canvas c) {
  c
    ..drawLine(
      const Offset(-40, -20),
      const Offset(34, -78),
      _line(const Color(0xFF6B4527), 9),
    )
    ..drawLine(
      const Offset(40, -20),
      const Offset(-34, -78),
      _line(const Color(0xFF6B4527), 9),
    );
  for (final s in const [-1.0, 1.0]) {
    c
      ..drawPath(
        Path()
          ..moveTo(0, -70)
          ..quadraticBezierTo(s * 30, -94, s * 64, -86)
          ..lineTo(s * 60, -46)
          ..quadraticBezierTo(s * 28, -54, 0, -34)
          ..close(),
        _fill(const Color(0xFF1F5A46)),
      )
      ..drawPath(
        Path()
          ..moveTo(0, -74)
          ..quadraticBezierTo(s * 28, -97, s * 59, -89)
          ..lineTo(s * 55, -52)
          ..quadraticBezierTo(s * 26, -60, 0, -40)
          ..close(),
        _fill(const Color(0xFFFFFAEC)),
      );
    for (var i = 0; i < 3; i++) {
      c.drawLine(
        Offset(s * 11, -72.0 + i * 9),
        Offset(s * 47, -81.0 + i * 9),
        _line(const Color(0x66604A2E), 2.5),
      );
    }
  }
}

// ── Things ────────────────────────────────────────────────────────────────

Paint _fill(Color color) => Paint()..color = color;

Paint _line(Color color, double width) => Paint()
  ..color = color
  ..style = PaintingStyle.stroke
  ..strokeWidth = width
  ..strokeCap = StrokeCap.round
  ..strokeJoin = StrokeJoin.round;

void _gradient(Canvas c, Rect rect, List<Color> colors) => c.drawRect(
  rect,
  Paint()
    ..shader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: colors,
    ).createShader(rect),
);

void _sky(Canvas c, Color top, Color low) =>
    _gradient(c, const Rect.fromLTWH(0, 0, 1280, 640), [top, low]);

void _shadow(Canvas c, double w) => c.drawOval(
  Rect.fromCenter(center: const Offset(0, 2), width: w * 2, height: 34),
  _fill(const Color(0x44000000)),
);

/// A pointed arch that fills [r].
Path _arch(Rect r) => Path()
  ..moveTo(r.left, r.bottom)
  ..lineTo(r.left, r.top + r.width * 0.55)
  ..quadraticBezierTo(r.left, r.top + r.width * 0.16, r.center.dx, r.top)
  ..quadraticBezierTo(
    r.right,
    r.top + r.width * 0.16,
    r.right,
    r.top + r.width * 0.55,
  )
  ..lineTo(r.right, r.bottom)
  ..close();

/// The eight-pointed star.
void _star(Canvas c, Offset at, double r, Color color) {
  for (final turn in const [0.0, pi / 4]) {
    c
      ..save()
      ..translate(at.dx, at.dy)
      ..rotate(turn)
      ..drawRect(
        Rect.fromCenter(center: Offset.zero, width: r * 1.5, height: r * 1.5),
        _fill(color),
      )
      ..restore();
  }
}

void _stars(Canvas c, Rect area, double t, int count, {double alpha = 1}) {
  final random = Random(7);
  for (var i = 0; i < count; i++) {
    final at = Offset(
      area.left + random.nextDouble() * area.width,
      area.top + random.nextDouble() * area.height,
    );
    final glow = 0.55 + 0.45 * sin(t * (0.8 + random.nextDouble()) + i);
    c.drawCircle(
      at,
      1 + random.nextDouble() * 1.7,
      _fill(const Color(0xFFFFF6DC).withValues(alpha: glow * alpha)),
    );
  }
}

void _crescent(Canvas c, Offset at, double r, {double alpha = 1}) => c.drawPath(
  Path.combine(
    PathOperation.difference,
    Path()..addOval(Rect.fromCircle(center: at, radius: r)),
    Path()..addOval(
      Rect.fromCircle(
        center: at + Offset(r * 0.45, -r * 0.2),
        radius: r * 0.86,
      ),
    ),
  ),
  _fill(const Color(0xFFFFEFC0).withValues(alpha: alpha)),
);

void _rug(Canvas c) {
  Path shape(double inset) => Path()
    ..moveTo(210 + inset * 1.4, 556 + inset * 0.5)
    ..lineTo(1070 - inset * 1.4, 556 + inset * 0.5)
    ..lineTo(1190 - inset * 1.6, 690 - inset * 0.5)
    ..lineTo(90 + inset * 1.6, 690 - inset * 0.5)
    ..close();
  c
    ..drawPath(shape(0), _fill(const Color(0xFF8C3B33)))
    ..drawPath(shape(16), _line(const Color(0xFFE0BC78), 4))
    ..drawPath(shape(34), _fill(const Color(0xFF6F2C2A)));
}

void _lantern(Canvas c, Offset at, double glow, double swing) {
  c
    ..save()
    ..translate(at.dx, 0)
    ..rotate(swing)
    ..drawLine(
      Offset.zero,
      Offset(0, at.dy - 52),
      _line(const Color(0xFF8C7443), 4),
    )
    ..translate(0, at.dy)
    ..drawCircle(
      Offset.zero,
      130,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFD27A).withValues(alpha: 0.5 * glow),
            const Color(0x00FFD27A),
          ],
        ).createShader(Rect.fromCircle(center: Offset.zero, radius: 130)),
    )
    ..drawPath(
      Path()
        ..moveTo(-18, -34)
        ..quadraticBezierTo(0, -66, 18, -34)
        ..close(),
      _fill(const Color(0xFFC9AD72)),
    )
    ..drawPath(
      Path()
        ..moveTo(-20, -34)
        ..lineTo(20, -34)
        ..lineTo(32, 6)
        ..lineTo(20, 40)
        ..lineTo(-20, 40)
        ..lineTo(-32, 6)
        ..close(),
      _fill(
        Color.lerp(const Color(0xFFE9A94C), const Color(0xFFFFE2A0), glow)!,
      ),
    );
  for (final x in const [-10.0, 10.0]) {
    c.drawLine(
      Offset(x, -34),
      Offset(x * 1.1, 40),
      _line(const Color(0xFFA98A4E), 3),
    );
  }
  c
    ..drawLine(
      const Offset(-32, 6),
      const Offset(32, 6),
      _line(const Color(0xFFA98A4E), 3),
    )
    ..drawRect(
      const Rect.fromLTRB(-24, 38, 24, 48),
      _fill(const Color(0xFFC9AD72)),
    )
    ..restore();
}

void _window(Canvas c, Offset at, double scale, double lit) {
  final rect = Rect.fromCenter(
    center: at,
    width: 15 * scale,
    height: 22 * scale,
  );
  c.drawRect(
    rect,
    _fill(Color.lerp(const Color(0xFF32262A), const Color(0xFFFFD27A), lit)!),
  );
  if (lit > 0) {
    c.drawCircle(
      at,
      34 * scale,
      Paint()
        ..shader = RadialGradient(
          colors: [
            const Color(0xFFFFD27A).withValues(alpha: 0.45 * lit),
            const Color(0x00FFD27A),
          ],
        ).createShader(Rect.fromCircle(center: at, radius: 34 * scale)),
    );
  }
}

void _hills(
  Canvas c,
  double y,
  double h,
  double phase,
  Color day,
  Moment m,
  double lit,
) {
  final path = Path()..moveTo(0, 720);
  for (var x = 0.0; x <= 1280; x += 20) {
    path.lineTo(
      x,
      y -
          h *
              (sin(x / 150 + phase) * 0.6 + sin(x / 61 + phase * 3) * 0.4)
                  .abs(),
    );
  }
  path
    ..lineTo(1280, 720)
    ..close();
  c.drawPath(path, _fill(Color.lerp(const Color(0xFF2C2740), day, lit)!));
}

void _dune(Canvas c, double y, double h, double phase, Color color) {
  final path = Path()..moveTo(0, 720);
  for (var x = 0.0; x <= 1280; x += 16) {
    path.lineTo(x, y + h * sin(x / 210 + phase));
  }
  path
    ..lineTo(1280, 720)
    ..close();
  c.drawPath(path, _fill(color));
}

/// Two pairs of feet side by side, as far as [shown] of the way.
void _footprints(Canvas c, Offset from, Offset to, double shown, Color color) {
  final way = to - from;
  final steps = way.distance ~/ 26;
  for (var i = 0; i < steps * shown; i++) {
    final at = from + way * (i / steps);
    for (final lane in const [-11.0, 15.0]) {
      final foot = i.isEven ? 4.0 : -4.0;
      c
        ..save()
        ..translate(at.dx, at.dy + lane + foot)
        ..rotate(way.direction)
        ..drawOval(
          Rect.fromCenter(center: Offset.zero, width: 15, height: 6.5),
          _fill(color),
        )
        ..restore();
    }
  }
}

void _palm(Canvas c, Offset foot, double h, double sway) {
  final top = foot + Offset(h * sway + 14, -h);
  c.drawPath(
    Path()
      ..moveTo(foot.dx, foot.dy)
      ..quadraticBezierTo(foot.dx - 12, foot.dy - h / 2, top.dx, top.dy),
    _line(const Color(0xFF8A6542), 20),
  );
  for (var i = 0; i < 9; i++) {
    final angle = -pi + i * pi / 8 + sway * 2;
    final tip = top + Offset(cos(angle) * 118, sin(angle) * 62 + 46);
    final mid = top + Offset(cos(angle) * 66, sin(angle) * 78 - 12);
    c.drawPath(
      Path()
        ..moveTo(top.dx, top.dy)
        ..quadraticBezierTo(mid.dx, mid.dy - 8, tip.dx, tip.dy)
        ..quadraticBezierTo(mid.dx, mid.dy + 22, top.dx, top.dy),
      _fill(i.isEven ? const Color(0xFF4F7A48) : const Color(0xFF659457)),
    );
  }
}

void _border(Canvas c, {bool dark = false}) {
  final gold = dark ? const Color(0x88C9AD72) : const Color(0xFFC9AD72);
  c.drawRRect(
    RRect.fromRectAndRadius(
      const Rect.fromLTRB(44, 40, 1236, 680),
      const Radius.circular(26),
    ),
    _line(gold, 4),
  );
  for (final at in const [
    Offset(44, 40),
    Offset(1236, 40),
    Offset(44, 680),
    Offset(1236, 680),
  ]) {
    _star(c, at, 24, dark ? const Color(0xFFC9AD72) : const Color(0xFF124A39));
  }
}

// ── Words ─────────────────────────────────────────────────────────────────

TextPainter _words(
  String text,
  double size,
  Color color, {
  bool bold = false,
  double width = 1100,
}) => TextPainter(
  text: TextSpan(
    text: text,
    style: TextStyle(
      fontFamily: 'Plex',
      fontFamilyFallback: const ['Amiri'],
      fontSize: size,
      height: 1.5,
      color: color,
      fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
    ),
  ),
  textAlign: TextAlign.center,
  textDirection: TextDirection.rtl,
)..layout(maxWidth: width);

void _text(
  Canvas c,
  String text,
  Offset center,
  double size,
  Color color, {
  bool bold = false,
}) {
  final p = _words(text, size, color, bold: bold);
  p.paint(c, center - Offset(p.width / 2, p.height / 2));
}

void _caption(Canvas c, String text) {
  final p = _words(text, 33, Colors.white, width: 1060);
  final box = Rect.fromCenter(
    center: Offset(640, 700 - p.height / 2 - 12),
    width: p.width + 56,
    height: p.height + 14,
  );
  c.drawRRect(
    RRect.fromRectAndRadius(box, const Radius.circular(18)),
    _fill(const Color(0xD90F221C)),
  );
  p.paint(c, box.center - Offset(p.width / 2, p.height / 2));
}

/// What the girl says, above her head.
void _bubble(Canvas c, String text, double shown) {
  if (shown <= 0) return;
  final p = _words(text, 32, const Color(0xFF1D3B30), bold: true, width: 330);
  final box = Rect.fromLTWH(
    60,
    300 - p.height - 36,
    p.width + 60,
    p.height + 36,
  );
  c
    ..save()
    ..translate(330, 330)
    ..scale(Curves.easeOutBack.transform(shown))
    ..translate(-330, -330)
    ..drawRRect(
      RRect.fromRectAndRadius(box, const Radius.circular(28)),
      _fill(const Color(0xFFFFFDF8)),
    )
    ..drawPath(
      Path()
        ..moveTo(270, box.bottom - 4)
        ..lineTo(330, 336)
        ..lineTo(322, box.bottom - 4)
        ..close(),
      _fill(const Color(0xFFFFFDF8)),
    );
  p.paint(c, box.center - Offset(p.width / 2, p.height / 2));
  c.restore();
}

void _name(
  Canvas c,
  Offset at,
  String text,
  double shown, {
  bool gold = false,
}) {
  if (shown <= 0) return;
  final p = _words(
    text,
    42,
    gold ? const Color(0xFF3B2A12) : Colors.white,
    bold: true,
  );
  final box = Rect.fromCenter(
    center: Offset.zero,
    width: p.width + 64,
    height: 84,
  );
  c
    ..save()
    ..translate(at.dx, at.dy)
    ..scale(Curves.easeOutBack.transform(shown))
    ..drawRRect(
      RRect.fromRectAndRadius(box, const Radius.circular(42)),
      _fill(gold ? const Color(0xFFE3C480) : const Color(0xFF1F5A46)),
    );
  p.paint(c, -Offset(p.width / 2, p.height / 2));
  c.restore();
}
