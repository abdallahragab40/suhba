part of 'film.dart';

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

/// The footprints of each walker in [lanes], as far as [shown] of the way.
void _footprint(
  Canvas c,
  Offset from,
  Offset to,
  double shown,
  Color color,
  List<double> lanes,
) {
  final way = to - from;
  final steps = way.distance ~/ 26;
  for (var i = 0; i < steps * shown; i++) {
    final at = from + way * (i / steps);
    for (final lane in lanes) {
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

void _footprints(Canvas c, Offset from, Offset to, double shown, Color color) =>
    _footprint(c, from, to, shown, color, const [-11, 15]);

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
      fontFamily: AppFonts.plexArabic,
      fontFamilyFallback: const [AppFonts.amiri],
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
