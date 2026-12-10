import 'package:meta/meta.dart';
import 'package:suhba/core/domain/umm_al_qura.dart';

/// Where a day stands in the season Home marks: the last days before
/// Ramadan, Ramadan, its last ten nights, and the first days of Eid.
enum RamadanPhase { approaching, ramadan, lastTen, eid }

/// How many days before Ramadan Home starts to show it.
const ramadanLeadDays = 7;

/// How many days of Shawwal Home keeps the Eid card.
const eidDays = 3;

@immutable
class RamadanSeason {
  const RamadanSeason(this.phase, this.date, {this.daysToGo = 0});

  final RamadanPhase phase;

  /// Today, by the Umm al-Qura calendar.
  final UmmAlQuraDate date;

  /// Before Ramadan: how many days remain until its first day.
  final int daysToGo;

  /// The Hijri year of the Ramadan this belongs to.
  int get year => date.year;

  @override
  bool operator ==(Object other) =>
      other is RamadanSeason &&
      other.phase == phase &&
      other.date == date &&
      other.daysToGo == daysToGo;

  @override
  int get hashCode => Object.hash(phase, date, daysToGo);
}

/// The season of the local calendar [day], or null outside it. By the Umm
/// al-Qura calendar, which may differ by a day from the moon sighting in
/// the reader's country.
RamadanSeason? ramadanSeasonOn(DateTime day) {
  final date = UmmAlQuraDate.fromGregorian(day);
  if (date == null) return null;
  switch (date.month) {
    case 9:
      return RamadanSeason(
        date.day <= 20 ? RamadanPhase.ramadan : RamadanPhase.lastTen,
        date,
      );
    case 10 when date.day <= eidDays:
      return RamadanSeason(RamadanPhase.eid, date);
    case 8:
      final start = UmmAlQuraDate(date.year, 9, 1).toGregorian();
      final days = start
          .difference(DateTime(day.year, day.month, day.day))
          .inDays;
      if (days >= 1 && days <= ramadanLeadDays) {
        return RamadanSeason(RamadanPhase.approaching, date, daysToGo: days);
      }
  }
  return null;
}

/// The yearly notifications of the season.
enum SeasonNoticeKind {
  /// The morning of the first day of Ramadan.
  ramadan(month: 9, day: 1, hour: 9),

  /// The evening that begins the twenty-first night.
  lastTen(month: 9, day: 20, hour: 20),

  /// The morning of Eid al-Fitr.
  eid(month: 10, day: 1, hour: 8);

  const SeasonNoticeKind({
    required this.month,
    required this.day,
    required this.hour,
  });

  final int month;
  final int day;
  final int hour;
}

@immutable
class SeasonNotice {
  const SeasonNotice(this.kind, this.at);
  final SeasonNoticeKind kind;

  /// Local wall time.
  final DateTime at;

  @override
  bool operator ==(Object other) =>
      other is SeasonNotice && other.kind == kind && other.at == at;

  @override
  int get hashCode => Object.hash(kind, at);

  @override
  String toString() => 'SeasonNotice(${kind.name}, $at)';
}

/// The next time of each notification after [now]: this year's if it is
/// still to come, else next year's.
List<SeasonNotice> upcomingSeasonNotices(DateTime now) {
  final today = UmmAlQuraDate.fromGregorian(now);
  if (today == null) return const [];
  return [
    for (final kind in SeasonNoticeKind.values) ?_next(kind, today.year, now),
  ];
}

SeasonNotice? _next(SeasonNoticeKind kind, int year, DateTime now) {
  for (final y in [year, year + 1]) {
    final day = UmmAlQuraDate(y, kind.month, kind.day).toGregorian();
    final at = DateTime(day.year, day.month, day.day, kind.hour);
    if (at.isAfter(now)) return SeasonNotice(kind, at);
  }
  return null;
}

/// The words of the season's notifications.
@immutable
class SeasonCopy {
  const SeasonCopy({
    required this.titles,
    required this.bodies,
    required this.channel,
    required this.channelDescription,
  });

  final Map<SeasonNoticeKind, String> titles;
  final Map<SeasonNoticeKind, String> bodies;
  final String channel;
  final String channelDescription;
}
