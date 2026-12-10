part of 'film.dart';

// The films of the prophets' «في سطور», peace be upon them. The name and the
// summary are not read (the summary quotes the Qur'an), so each film starts
// on its first line.

/// The film of the prophet [name] («عليه السلام» added); [about] is the
/// name as it is said after «عن», when it differs. A `null` scene keeps the
/// one before it on the screen.
Film _prophet(
  String name,
  List<Scene?> scenes, {
  required int cover,
  String? about,
  bool children = true,
}) {
  const honorific = 'عليه السلام';
  return Film(
    cover: scenes[cover],
    opening: children
        ? home(says: 'جدّي، احكِ لنا عن ${about ?? name} $honorific!')
        : title('$name $honorific'),
    scenes: {
      'name': title('$name $honorific'),
      'summary': children ? home(grandfather: false) : lane(),
      for (final (i, scene) in scenes.indexed) 'overview.$i': ?scene,
    },
  );
}

void _ram(Canvas c, Moment m) {
  _shadow(c, 90);
  c
    ..save()
    ..scale(3.6);
  _sheep(c, Offset.zero, m.t * 0.2);
  c.restore();
}

/// The hoopoe, its crest raised.
void _hoopoe(Canvas c, Moment m) {
  c
    ..save()
    ..translate(0, -120)
    ..scale(2.4);
  for (var i = 0; i < 6; i++) {
    final a = -pi / 2 - 1.0 + i * 0.22;
    final tip = Offset(30 + cos(a) * 52, -104 + sin(a) * 52);
    c
      ..drawLine(const Offset(34, -104), tip, _line(const Color(0xFFE59A4A), 9))
      ..drawCircle(tip, 4.5, _fill(const Color(0xFF241814)));
  }
  c.restore();
  _bird(c, m, const Offset(0, -120), 2.4);
}

final _prophets = <String, Film>{
  'prophets/adam': _prophet('آدم', [
    desert(_nothing, dawn: true),
    names(const ['الماء', 'الشجر', 'الطير', 'الجبال']),
    garden(ember: true),
    garden(tree: true),
    lamps(1),
  ], cover: 3),
  'prophets/idris': _prophet('إدريس', [quran, lamps(3), heavens(4)], cover: 2),
  'prophets/nuh': _prophet('نوح', [
    lamps(1),
    moons(12),
    ark(0),
    ark(1),
    ark(2),
  ], cover: 4),
  'prophets/hud': _prophet('هود', [
    towers(),
    null,
    desert(_idols()),
    towers(storm: true),
    desert(_nothing, dawn: true),
  ], cover: 0),
  'prophets/salih': _prophet('صالح', [
    rockHouses(),
    rockHouses(camel: true),
    rockHouses(dusk: true),
    rockHouses(shaken: true),
  ], cover: 1),
  'prophets/ibrahim': _prophet('إبراهيم', [
    desert(_idols()),
    fire(cool: true),
    desert(_well),
    haram(_bricks),
    desert(_ram),
  ], cover: 1),
  'prophets/lut': _prophet(
    'لوط',
    [lamps(2), town(), town(night: true), town(stones: true)],
    children: false,
    cover: 1,
  ),
  'prophets/ismail': _prophet('إسماعيل', [
    desert(_well),
    haram(_bricks),
    room(_prayerMat),
    names(const ['كنانة', 'قريش', 'بنو هاشم', 'محمد ﷺ']),
  ], cover: 1),
  'prophets/ishaq': _prophet('إسحاق', [
    lamps(1),
    lamps(2),
    garden(),
    lamps(3),
  ], cover: 2),
  'prophets/yaqub': _prophet('يعقوب', [
    names(const ['إبراهيم', 'إسحاق', 'يعقوب', 'يوسف']),
    room(_shirt()),
    room(_nothing, night: true),
    room(_shirt(seen: true)),
    lamps(12),
  ], cover: 3),
  'prophets/yusuf': _prophet(
    'يوسف',
    [elevenStars(), caravan(), prison, harvest, elevenStars(bowed: true)],
    children: false,
    cover: 0,
  ),
  'prophets/ayyub': _prophet('أيوب', [
    lamps(1),
    room(_nothing, night: true),
    desert(_spring),
    garden(),
    quran,
  ], cover: 2),
  'prophets/shuayb': _prophet('شعيب', [
    town(),
    room(_scales),
    town(night: true),
    town(shaken: true),
  ], cover: 1),
  'prophets/musa': _prophet('موسى', [
    river,
    pasture,
    mountainFire,
    seaSplit,
    sea,
  ], cover: 3),
  'prophets/harun': _prophet('هارون', [
    lamps(2),
    mountainFire,
    desert(_idols()),
    mosque,
  ], cover: 0),
  'prophets/dhul-kifl': _prophet(
    'ذو الكفل',
    [quran, lamps(3), room(_sheets)],
    about: 'ذي الكفل',
    cover: 1,
  ),
  'prophets/dawud': _prophet('داود', [
    desert(_banner),
    mountainBirds,
    room(_shield),
    room(_scales),
    room(_dates),
  ], cover: 1),
  'prophets/sulayman': _prophet('سليمان', [
    mountainBirds,
    sea,
    ants,
    desert(_hoopoe, dawn: true),
    room(_staff),
  ], cover: 2),
  'prophets/ilyas': _prophet('إلياس', [
    desert(_idols()),
    lamps(3),
    quran,
  ], cover: 0),
  'prophets/alyasa': _prophet('اليسع', [
    quran,
    lamps(4),
    room(_sheets),
  ], cover: 1),
  'prophets/yunus': _prophet('يونس', [
    sea,
    null,
    whale,
    shore,
    town(),
  ], cover: 2),
  'prophets/zakariyya': _prophet('زكريا', [
    mihrab(),
    room(_nothing, night: true),
    mihrab(night: true),
    lamps(3),
    null,
  ], cover: 0),
  'prophets/yahya': _prophet('يحيى', [
    lamps(1),
    room(_sheets),
    garden(),
    heavens(2),
  ], cover: 3),
  'prophets/isa': _prophet('عيسى', [
    desert(_palmAndStream),
    room(_cradle),
    room(_sheets),
    makkah,
    heavens(2),
  ], cover: 0),
};
