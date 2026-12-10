import 'package:meta/meta.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/shared/content/domain/prophets.dart';

/// How far the reader got in one prophet's story.
@immutable
class ProphetReading {
  const ProphetReading({
    required this.completed,
    required this.sectionCount,
    required this.updatedAt,
    this.unfinished,
  });

  /// Passages finished.
  final int completed;
  final int sectionCount;

  /// When any of his passages was last read.
  final DateTime updatedAt;

  /// The most recent passage left part-read, if any.
  final ReadingProgress? unfinished;

  bool get finished => sectionCount > 0 && completed >= sectionCount;
}

/// Each started prophet's reading, by prophet id, from every saved
/// position. Prophets not in [prophets] are left out.
Map<String, ProphetReading> prophetsReading(
  List<ReadingProgress> all,
  List<ProphetSummary> prophets,
) {
  final counts = {for (final p in prophets) p.id: p.sectionCount};
  final byProphet = <String, List<ReadingProgress>>{};
  for (final p in all) {
    if (p.target != ProgressTarget.prophetSection) continue;
    if (!counts.containsKey(p.parentId)) continue;
    (byProphet[p.parentId] ??= []).add(p);
  }
  return {
    for (final MapEntry(key: id, value: positions) in byProphet.entries)
      id: ProphetReading(
        completed: positions.where((p) => p.completed).length,
        sectionCount: counts[id]!,
        updatedAt: positions
            .map((p) => p.updatedAt)
            .reduce((a, b) => a.isAfter(b) ? a : b),
        unfinished:
            (positions.where((p) => !p.completed).toList()
                  ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt)))
                .firstOrNull,
      ),
  };
}

/// Where to pick the prophets up: the most recently read prophet not yet
/// finished (at his part-read passage, or else his page), else the first
/// prophet after the furthest one finished. Null with nothing read, or
/// when every prophet is finished.
(ProphetSummary, String?)? resumeProphets(
  List<ProphetSummary> prophets,
  Map<String, ProphetReading> read,
) {
  final open = [
    for (final p in prophets)
      if (read[p.id] case final r? when !r.finished) (p, r),
  ]..sort((a, b) => b.$2.updatedAt.compareTo(a.$2.updatedAt));
  if (open.firstOrNull case (final p, final r)) {
    return (p, r.unfinished?.targetId);
  }
  final furthest = prophets.lastIndexWhere(
    (p) => read[p.id]?.finished ?? false,
  );
  if (furthest < 0 || furthest == prophets.length - 1) return null;
  return (prophets[furthest + 1], null);
}
