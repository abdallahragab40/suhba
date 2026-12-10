import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/features/narration/domain/narration.dart';

/// The recordings in the app read the text in the app. When a text is
/// edited, record its line again (tool/narration/render_narration.py).
void main() {
  final source = File('assets/narration/index.json').readAsStringSync();

  test('every track is bundled, in order and within its length', () {
    final tracks = parseNarrationIndex(source);
    expect(tracks, isNotEmpty);
    for (final track in tracks.values) {
      expect(File(track.asset).existsSync(), isTrue, reason: track.asset);
      expect(track.parts.first.start, Duration.zero, reason: track.id);
      final starts = [for (final p in track.parts) p.start];
      expect(starts, [...starts]..sort(), reason: track.id);
      expect(starts.last, lessThan(track.duration), reason: track.id);
    }
    final bundled = {
      for (final f in Directory('assets/narration').listSync())
        if (f.path.endsWith('.m4a')) f.path,
    };
    expect(bundled, {for (final t in tracks.values) t.asset});
  });

  test('every line still reads the text on the screen', () {
    final stale = <String>[];
    final index = jsonDecode(source) as Map<String, dynamic>;
    for (final MapEntry(key: id, :value) in index.entries) {
      final [kind, name] = id.split('/');
      final folder = kind == 'seerah' ? 'seerah/chapters' : kind;
      // A story's chapter `<story>.<n>` is in the story's own file.
      final file = File(
        kind == 'app'
            ? 'lib/core/l10n/app_ar.arb'
            : 'content/$folder/${name.split('.').first}.json',
      );
      var content = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      if (kind == 'stories') {
        content = (content['chapters'] as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .firstWhere((c) => c['id'] == name);
      }
      final parts = (value as Map<String, dynamic>)['parts'] as List<dynamic>;
      for (final part in parts.cast<Map<String, dynamic>>()) {
        final unit = part['unit'] as String;
        final text = kind == 'app'
            ? (content['${name}Film'] as String)
                  .split('\n')
                  .elementAtOrNull(int.parse(unit.split('.').last))
            : _textOf(content, unit.split('.'));
        final hash = text == null
            ? null
            : '${sha1.convert(utf8.encode(text))}'.substring(0, 12);
        if (hash != part['text']) stale.add('$id.$unit');
      }
    }
    expect(stale, isEmpty, reason: 'record these lines again');
  });
}

String? _textOf(Map<String, dynamic> content, List<String> unit) {
  final Object? holder = switch (unit) {
    [final field] => content[field],
    [final group, final n, ...final rest] =>
      switch ((content[group == 'block' ? 'blocks' : group] as List<dynamic>)
          .elementAtOrNull(int.parse(n))) {
        final Map<String, dynamic> item =>
          item[rest.isEmpty ? 'text' : 'summary'],
        _ => null,
      },
    _ => null,
  };
  return holder is Map<String, dynamic> ? holder['ar'] as String? : null;
}
