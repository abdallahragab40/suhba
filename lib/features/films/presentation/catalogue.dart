part of 'film.dart';

Film _tale(String title, Map<String, Scene> scenes) => Film(
  opening: home(says: 'جدّي، احكِ لنا «$title»!'),
  scenes: {
    'title': home(says: 'جدّي، احكِ لنا «$title»!'),
    ...scenes,
  },
);

/// A Companion's summary: a scene for each of its lines. Where it speaks of
/// what is not for [children], they do not ask for it. [cover] is the scene that
/// stands for the Companion in a list.
Film _summary(
  String name,
  List<Scene> scenes, {
  required int cover,
  bool children = true,
}) => Film(
  cover: scenes[cover],
  opening: children
      ? home(says: 'جدّي، احكِ لنا عن ${_after(name)}!')
      : title(name),
  scenes: {
    'name': title(name),
    'summary': children ? home(grandfather: false) : lane(),
    for (final (i, scene) in scenes.indexed) 'overview.$i': scene,
  },
);

/// [name] as it is said after «عن», its joined words kept on one line.
String _after(String name) => name
    .replaceFirst(RegExp('^أبو '), 'أبي ')
    .replaceAllMapped(RegExp('(عبد|أبي|أم|بن|بنت) '), (m) => '${m[1]}\u00A0');

/// The forefather [short] shares with the Prophet ﷺ.
Scene _kin(String short, String forefather) =>
    tree(root: forefather, right: short, left: 'النبي ﷺ');

/// The films in the app, by [NarrationTrack.id].
final films = <String, Film>{
  ..._seerah,
  ..._app,
  ..._prophets,
  'companions/abu-bakr': _summary('أبو بكر الصدّيق', [
    _kin('أبو بكر', 'مُرّة بن كعب'),
    makkah,
    cave,
    mosque,
    quran,
  ], cover: 2),
  'companions/umar': _summary('عمر بن الخطاب', [
    _kin('عمر', 'كعب بن لؤي'),
    makkah,
    road(),
    room(_sheets),
    drought,
  ], cover: 2),
  'companions/uthman': _summary('عثمان بن عفان', [
    _kin('عثمان', 'عبد مناف'),
    makkah,
    room(_care, night: true),
    room(_washing),
    mosque,
  ], cover: 4),
  'companions/ali': _summary('علي بن أبي طالب', [
    _kin('علي', 'عبد المطلب'),
    makkah,
    lane(joined: true),
    mosque,
    room(_patched),
  ], cover: 2),
  'companions/talha': _summary('طلحة بن عبيد الله', [
    _kin('طلحة', 'مُرّة بن كعب'),
    makkah,
    desert(_underArrows),
    lamps(10),
    room(_given),
  ], cover: 2),
  'companions/zubayr': _summary('الزبير بن العوام', [
    _kin('الزبير', 'قُصيّ بن كلاب'),
    makkah,
    desert(_yellowTurban),
    lamps(10),
    room(_shield),
  ], cover: 2),
  'companions/abd-al-rahman-ibn-awf': _summary('عبد الرحمن بن عوف', [
    _kin('عبد الرحمن', 'كلاب بن مُرّة'),
    makkah,
    room(_agreement),
    desert(_rows, dawn: true),
    room(_nothing, door: true),
  ], cover: 3),
  'companions/sad-ibn-abi-waqqas': _summary('سعد بن أبي وقاص', [
    _kin('سعد', 'كلاب بن مُرّة'),
    makkah,
    desert(_firstArrow),
    nightWatch,
    room(_bracelets),
  ], cover: 2),
  'companions/said-ibn-zayd': _summary('سعيد بن زيد', [
    _kin('سعيد', 'كعب بن لؤي'),
    makkah,
    desert(_shield),
    road(away: true),
    city(),
  ], cover: 4),
  'companions/abu-ubaydah': _summary('أبو عبيدة بن الجراح', [
    _kin('أبو عبيدة', 'فِهر بن مالك'),
    makkah,
    road(away: true),
    shelter,
    room(_given),
  ], cover: 3),
  'companions/abdullah-ibn-abbas': _summary('عبد الله بن عباس', [
    room(_sheets),
    quran,
    sunset,
  ], cover: 1),
  'companions/abdullah-ibn-masud': _summary('عبد الله بن مسعود', [
    makkah,
    room(_sandals),
    lamps(4),
    city(plain: true),
    sunset,
  ], cover: 1),
  'companions/abdullah-ibn-rawahah': _summary('عبد الله بن رواحة', [
    lamps(12),
    trench,
    desert(_banner),
  ], cover: 2),
  'companions/abdullah-ibn-umar': _summary('عبد الله بن عمر', [
    mosque,
    room(_sheets),
    sunset,
  ], cover: 0),
  'companions/abu-ayyub-al-ansari': _summary('أبو أيوب الأنصاري', [
    twoFloors(moved: false),
    twoFloors(moved: true),
    desert(_shield),
  ], cover: 0),
  'companions/abu-dharr': _summary('أبو ذر الغفاري', [
    makkah,
    lane(steps: 2),
    desert(_oneTent),
  ], cover: 2),
  'companions/abu-hurayrah': _summary('أبو هريرة', [
    road(),
    room(_cloak),
    sunset,
  ], cover: 1),
  'companions/abu-musa-al-ashari': _summary('أبو موسى الأشعري', [
    sea,
    quran,
    yemen,
    sunset,
  ], cover: 2),
  'companions/aisha': _summary(
    'عائشة بنت أبي بكر',
    [
      lane(joined: true),
      quran,
      room(_care, night: true),
      room(_sheets),
      room(_given),
    ],
    children: false,
    cover: 3,
  ),
  'companions/ammar-ibn-yasir': _summary('عمار بن ياسر', [
    makkah,
    road(),
    lane(steps: 1),
    room(_nothing, door: true),
  ], cover: 1),
  'companions/anas-ibn-malik': _summary('أنس بن مالك', [
    lane(steps: 2),
    orchard,
    city(plain: true),
    sunset,
  ], cover: 1),
  'companions/asma-bint-abi-bakr': _summary('أسماء بنت أبي بكر', [
    room(_provisions(3)),
    room(_dates),
    sunset,
  ], cover: 0),
  'companions/bilal': _summary('بلال بن رباح', [
    room(_nothing, door: true),
    makkah,
    city(),
  ], cover: 1),
  'companions/fatimah': _summary('فاطمة بنت رسول الله ﷺ', [
    road(),
    lane(joined: true),
    nightSky,
  ], cover: 1),
  'companions/hafsa': _summary('حفصة بنت عمر', [
    lane(joined: true),
    quran,
    room(_sheets),
    sunset,
  ], cover: 1),
  'companions/hamzah': _summary(
    'حمزة بن عبد المطلب',
    [makkah, desert(_arms), sunset],
    children: false,
    cover: 1,
  ),
  'companions/hudhayfah-ibn-al-yaman': _summary('حذيفة بن اليمان', [
    room(_agreement),
    room(_lamp, night: true),
    city(plain: true),
  ], cover: 1),
  'companions/jafar-ibn-abi-talib': _summary('جعفر بن أبي طالب', [
    sea,
    lane(steps: 2),
    desert(_banner),
  ], cover: 0),
  'companions/juwayriyah': _summary(
    'جويرية بنت الحارث',
    [camp(1), room(_nothing, door: true), room(_prayerMat)],
    children: false,
    cover: 2,
  ),
  'companions/khabbab-ibn-al-aratt': _summary('خبّاب بن الأرت', [
    makkah,
    desert(_shield),
    room(_care, night: true),
  ], cover: 1),
  'companions/khadijah': _summary('خديجة بنت خويلد', [
    market(),
    lamps(2),
    makkah,
    nightSky,
    sunset,
  ], cover: 0),
  'companions/khalid-ibn-al-walid': _summary('خالد بن الوليد', [
    road(),
    desert(_banner),
    room(_arms),
    room(_shield),
    sunset,
  ], cover: 2),
  'companions/maymunah': _summary('ميمونة بنت الحارث', [
    renamed('برّة', 'ميمونة'),
    desert(_oneTent),
    lane(joined: true),
    sunset,
  ], cover: 1),
  'companions/muadh-ibn-jabal': _summary('معاذ بن جبل', [
    camp(2),
    road(away: true),
    yemen,
    room(_sheets),
    sunset,
  ], cover: 2),
  'companions/musab-ibn-umayr': _summary('مصعب بن عمير', [
    road(),
    quran,
    room(_dates),
  ], cover: 1),
  'companions/sad-ibn-muadh': _summary(
    'سعد بن معاذ',
    [desert(_shield), desert(_oneTent), nightSky, sunset],
    children: false,
    cover: 0,
  ),
  'companions/safiyyah-bint-huyayy': _summary(
    'صفية بنت حيي',
    [orchard, room(_dates), sunset],
    children: false,
    cover: 0,
  ),
  'companions/salman-al-farisi': _summary('سلمان الفارسي', [
    road(),
    trench,
    room(_weaving),
  ], cover: 1),
  'companions/sawdah': _summary('سودة بنت زمعة', [
    sea,
    lamps(2),
    lane(joined: true),
  ], cover: 0),
  'companions/ubayy-ibn-kab': _summary('أُبَيّ بن كعب', [
    quran,
    nightSky,
    gathering,
  ], cover: 2),
  'companions/umm-habibah': _summary('أم حبيبة', [
    sea,
    lamps(12),
    lane(joined: true),
  ], cover: 0),
  'companions/umm-salamah': _summary('أم سلمة', [
    road(),
    lane(joined: true),
    camp(1),
    room(_sheets),
    sunset,
  ], cover: 2),
  'companions/usamah-ibn-zayd': _summary(
    'أسامة بن زيد',
    [makkah, desert(_arms), desert(_banner)],
    children: false,
    cover: 2,
  ),
  'companions/zayd-ibn-harithah': _summary('زيد بن حارثة', [
    room(_nothing, door: true),
    quran,
    desert(_banner),
  ], cover: 2),
  'companions/zayd-ibn-thabit': _summary('زيد بن ثابت', [
    lane(steps: 1),
    room(_sheets),
    quran,
    room(_coins),
    sunset,
  ], cover: 1),
  'companions/zaynab-bint-jahsh': _summary(
    'زينب بنت جحش',
    [_kin('زينب', 'عبد المطلب'), quran, room(_prayerMat), sunset],
    children: false,
    cover: 3,
  ),
  'companions/zaynab-bint-khuzaymah': _summary('زينب بنت خزيمة', [
    room(_given),
    lane(joined: true),
    sunset,
  ], cover: 1),
  'stories/little-bird.1': _tale('طائر أبي عمير', {
    'block.0': lane(),
    'block.1': room(_birdHops),
    'block.2': room(_birdAtDoor, door: true),
    'block.3': home(grandfather: false),
  }),
  'stories/the-errand.1': _tale('أنس والحاجة', {
    'block.0': lane(),
    'block.1': lane(steps: 1),
    'block.2': market(steps: true),
    'block.3': lane(steps: 2),
    'block.4': moons(10),
    'block.5': home(grandfather: false),
  }),
  'stories/asmas-belt.1': _tale('نطاق أسماء', {
    'block.0': room(_provisions(0)),
    'block.1': room(_provisions(1)),
    'block.2': room(_provisions(2)),
    'block.3': room(_provisions(3)),
    'block.4': home(grandfather: false),
  }),
  'stories/in-the-cave.1': _tale('في الغار', {
    'block.0': cave,
    'block.1': caveNight(),
    'block.2': caveNight(sheep: true),
    'block.3': insideCave(steps: true),
    'block.4': insideCave(),
    'block.5': home(grandfather: false),
  }),
  'stories/show-me-the-market.1': _tale('دلّوني على السوق', {
    'block.0': lane(joined: true),
    'block.1': room(_coins),
    'block.2': lane(steps: 1),
    'block.3': market(goods: true),
    'block.4': home(grandfather: false),
  }),
  'stories/cup-of-milk.1': _tale('قدح اللبن', {
    'block.0': lane(noon: true),
    'block.1': lane(steps: 2),
    'block.2': room(_milk),
    'block.3': cupGoesRound,
    'block.4': room(_milk),
    'block.5': room(_milkDrunk),
    'block.6': home(grandfather: false),
  }),
  'stories/bilals-steps.1': _tale('خطوات بلال', {
    'block.0': mosque,
    'block.1': room(_sandals, night: true),
    'block.2': room(_washing),
    'block.3': home(grandfather: false),
  }),
  'stories/umm-salamahs-advice.1': _tale('رأي أم سلمة', {
    'block.0': camp(0),
    'block.1': camp(1),
    'block.2': camp(2),
    'block.3': camp(3),
    'block.4': home(grandfather: false),
  }),
};
