import 'dart:convert';

import 'package:meta/meta.dart';

/// One recorded track: a Companion's summary, a Seerah chapter or a story's
/// chapter, read aloud. It reads the text on the screen, line by line ([parts]).
@immutable
class NarrationTrack {
  const NarrationTrack({
    required this.id,
    required this.asset,
    required this.duration,
    required this.parts,
  });

  static String companionId(String id) => 'companions/$id';
  static String seerahId(String id) => 'seerah/$id';
  static String chapterId(String id) => 'stories/$id';
  static String prophetId(String id) => 'prophets/$id';

  /// `companions/<id>`, `seerah/<id>` or `stories/<chapter id>`.
  final String id;
  final String asset;
  final Duration duration;
  final List<NarrationPart> parts;

  /// The part being read at [position].
  int partAt(Duration position) {
    final next = parts.indexWhere((p) => p.start > position);
    return next < 0 ? parts.length - 1 : (next == 0 ? 0 : next - 1);
  }

  /// Where the line [lines] away from the one at [position] starts; null
  /// past the last line. Going back from well into a line restarts it.
  Duration? lineFrom(Duration position, int lines) {
    final at = partAt(position);
    final restart =
        lines < 0 && position - parts[at].start > const Duration(seconds: 3);
    final to = restart ? at : at + lines;
    return to >= parts.length ? null : parts[to < 0 ? 0 : to].start;
  }
}

/// A line of a track: what it reads and when it starts.
@immutable
class NarrationPart {
  const NarrationPart({required this.unit, required this.start});

  /// `name`, `title`, `summary`, `overview.N`, `block.N` or
  /// `block.N.intro` (see tool/narration/render_narration.py).
  final String unit;
  final Duration start;

  /// Whether this part reads item [index] of [group]: `overview` or `block`.
  bool reads(String group, int index) {
    final name = unit.split('.');
    return name.length > 1 && name[0] == group && name[1] == '$index';
  }
}

/// Reads assets/narration/index.json.
Map<String, NarrationTrack> parseNarrationIndex(String source) {
  Duration seconds(Object? value) =>
      Duration(milliseconds: ((value! as num) * 1000).round());
  final json = jsonDecode(source) as Map<String, dynamic>;
  return {
    for (final MapEntry(key: id, :value) in json.entries)
      if (value case {
        'file': final String file,
        'seconds': final num length,
        'parts': final List<dynamic> parts,
      })
        id: NarrationTrack(
          id: id,
          asset: 'assets/narration/$file',
          duration: seconds(length),
          parts: [
            for (final part in parts.cast<Map<String, dynamic>>())
              NarrationPart(
                unit: part['unit'] as String,
                start: seconds(part['start']),
              ),
          ],
        ),
  };
}
