import 'package:suhba/shared/content/domain/companion.dart';
import 'package:suhba/shared/content/domain/prophets.dart';
import 'package:suhba/shared/content/domain/review.dart';

/// The companion featured on [date]: the same all day, a different one the
/// next day, cycling through everyone in order. Works offline (it depends
/// only on the local date).
///
/// On the published channel only approved companions can be featured; on
/// the draft channel everyone can (and is labelled as a draft).
CompanionSummary? featuredFor(
  DateTime date,
  List<CompanionSummary> companions, {
  required ContentChannel channel,
}) {
  final eligible = channel == ContentChannel.published
      ? companions.where((c) => c.review.isApproved).toList()
      : companions;
  if (eligible.isEmpty) return null;
  return eligible[_day(date) % eligible.length];
}

/// The prophet of [date], like [featuredFor]: one a day, all day, in the
/// order of «قصص الأنبياء», approved ones only on the published channel.
ProphetSummary? prophetOfTheDay(
  DateTime date,
  List<ProphetSummary> prophets, {
  required ContentChannel channel,
}) {
  final eligible = channel == ContentChannel.published
      ? prophets.where((p) => p.review.isApproved).toList()
      : prophets;
  if (eligible.isEmpty) return null;
  return eligible[_day(date) % eligible.length];
}

/// Days from 1970 to [date]'s local calendar day.
int _day(DateTime date) => DateTime.utc(
  date.year,
  date.month,
  date.day,
).difference(DateTime.utc(1970)).inDays;
