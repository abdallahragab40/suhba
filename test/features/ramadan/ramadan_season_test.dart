import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/core/domain/umm_al_qura.dart';
import 'package:suhba/features/ramadan/domain/ramadan_season.dart';

void main() {
  DateTime day(int month, int d, [int year = 1448]) =>
      UmmAlQuraDate(year, month, d).toGregorian();

  test('Ramadan 1448 begins on 8 February 2027 by Umm al-Qura', () {
    expect(day(9, 1), DateTime(2027, 2, 8));
    expect(day(10, 1), DateTime(2027, 3, 9));
    expect(
      UmmAlQuraDate.fromGregorian(day(9, 1)),
      const UmmAlQuraDate(1448, 9, 1),
    );
  });

  test(
    'the season: a week before, Ramadan, its last ten, three days of Eid',
    () {
      expect(ramadanSeasonOn(DateTime(2026, 12, 10)), isNull);
      expect(ramadanSeasonOn(DateTime(2027, 1, 31)), isNull, reason: '8 days');
      expect(
        ramadanSeasonOn(DateTime(2027, 2)),
        RamadanSeason(
          RamadanPhase.approaching,
          UmmAlQuraDate.fromGregorian(DateTime(2027, 2))!,
          daysToGo: 7,
        ),
      );
      expect(ramadanSeasonOn(day(8, 29))?.daysToGo, isPositive);
      expect(ramadanSeasonOn(day(9, 1))?.phase, RamadanPhase.ramadan);
      expect(ramadanSeasonOn(day(9, 20))?.phase, RamadanPhase.ramadan);
      expect(ramadanSeasonOn(day(9, 21))?.phase, RamadanPhase.lastTen);
      expect(ramadanSeasonOn(day(9, 29))?.phase, RamadanPhase.lastTen);
      expect(ramadanSeasonOn(day(10, 1))?.phase, RamadanPhase.eid);
      expect(ramadanSeasonOn(day(10, 3))?.phase, RamadanPhase.eid);
      expect(ramadanSeasonOn(day(10, 4)), isNull);
      expect(ramadanSeasonOn(day(9, 3))?.year, 1448);
    },
  );

  test('the next notifications: this year while to come, else next year', () {
    expect(upcomingSeasonNotices(DateTime(2026, 12, 10)), [
      SeasonNotice(SeasonNoticeKind.ramadan, DateTime(2027, 2, 8, 9)),
      SeasonNotice(SeasonNoticeKind.lastTen, DateTime(2027, 2, 27, 20)),
      SeasonNotice(SeasonNoticeKind.eid, DateTime(2027, 3, 9, 8)),
    ]);
    // On the first day after nine, the next Ramadan is next year's.
    final during = upcomingSeasonNotices(DateTime(2027, 2, 8, 10));
    final nextRamadan = day(9, 1, 1449);
    expect(during, [
      SeasonNotice(
        SeasonNoticeKind.ramadan,
        DateTime(nextRamadan.year, nextRamadan.month, nextRamadan.day, 9),
      ),
      SeasonNotice(SeasonNoticeKind.lastTen, DateTime(2027, 2, 27, 20)),
      SeasonNotice(SeasonNoticeKind.eid, DateTime(2027, 3, 9, 8)),
    ]);
    expect(
      upcomingSeasonNotices(DateTime(2027, 3, 10)).map((n) => n.at.year),
      everyElement(2028),
    );
  });
}
