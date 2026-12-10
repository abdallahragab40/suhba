part of 'film.dart';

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
