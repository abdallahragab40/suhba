part of 'film.dart';

Film _lines(List<Scene> scenes) => Film(
  opening: scenes.first,
  scenes: {for (final (i, scene) in scenes.indexed) 'line.$i': scene},
);

/// The films about the app and its sections. The lines of `app/<name>` are
/// `<name>Film` in the app's texts, one to a row.
final _app = <String, Film>{
  'app/overview': _lines([
    title('صُحبة'),
    makkah,
    names(['أبو بكر', 'خديجة', 'عمر', 'عائشة', 'بلال', 'سلمان']),
    _ways,
    home(),
    names(['مجانًا', 'بلا إعلانات', 'بلا إنترنت']),
    title('أهلًا بك في صُحبة'),
  ]),
  'app/seerah': _lines([
    title('السيرة النبوية'),
    makkah,
    hira(light: true),
    mosque,
    arafah(),
    _ways,
  ]),
  'app/companions': _lines([
    title('الصحابة'),
    road(away: true),
    names([
      'الراشدون',
      'العشرة المبشرون',
      'المهاجرون',
      'الأنصار',
      'أمهات المؤمنين',
      'أهل بدر',
    ]),
    quran,
    _ways,
  ]),
  'app/prophets': _lines([
    title('قصص الأنبياء'),
    names(['آدم', 'نوح', 'إبراهيم', 'موسى', 'عيسى', 'محمد ﷺ']),
    quran,
    ark(1),
    fire(cool: true),
    seaSplit,
    _ways,
  ]),
};

/// A book, headphones and a film: the ways into the app's texts.
void _ways(Canvas c, Moment m) {
  _gradient(c, Offset.zero & filmSize, const [
    Color(0xFF1B4A3A),
    Color(0xFF12352A),
  ]);
  _border(c, dark: true);
  const gold = Color(0xFFE9CF95);
  for (final (i, draw) in [_bookSign, _headphonesSign, _filmSign].indexed) {
    final shown = m.share(0.04 + i * 0.22, 0.14 + i * 0.22);
    if (shown == 0) continue;
    c
      ..save()
      ..translate(990 - i * 350, 340 + 5 * sin(m.t * 1.4 + i))
      ..scale(Curves.easeOutBack.transform(shown))
      ..drawCircle(Offset.zero, 138, _fill(const Color(0xFF235A47)))
      ..drawCircle(Offset.zero, 138, _line(gold, 5));
    draw(c, gold);
    c.restore();
  }
}

void _bookSign(Canvas c, Color color) {
  for (final side in const [-1.0, 1.0]) {
    c.drawPath(
      Path()
        ..moveTo(side * 5, -38)
        ..quadraticBezierTo(side * 40, -62, side * 78, -46)
        ..lineTo(side * 78, 46)
        ..quadraticBezierTo(side * 40, 30, side * 5, 54)
        ..close(),
      _fill(color),
    );
  }
}

void _headphonesSign(Canvas c, Color color) {
  c.drawArc(
    Rect.fromCircle(center: const Offset(0, 8), radius: 62),
    pi,
    pi,
    false,
    _line(color, 13),
  );
  for (final x in const [-62.0, 62.0]) {
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x * 0.94, 32), width: 34, height: 60),
        const Radius.circular(13),
      ),
      _fill(color),
    );
  }
}

void _filmSign(Canvas c, Color color) => c.drawPath(
  Path()
    ..moveTo(-34, -56)
    ..lineTo(62, 0)
    ..lineTo(-34, 56)
    ..close(),
  _fill(color),
);
