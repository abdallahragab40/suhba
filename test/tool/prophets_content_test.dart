// These tests edit raw content JSON in place, which is dynamically typed.
// ignore_for_file: avoid_dynamic_calls

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/shared/content/domain/review.dart';

import '../../tool/src/content/builder.dart';
import '../../tool/src/content/issues.dart';
import '../../tool/src/content/schema_set.dart';
import '../../tool/src/content/validator.dart';
import 'content_fixture.dart';

/// The prophets section in the content pipeline: its rules, and what each
/// channel ships.
void main() {
  final schemas = SchemaSet.fromFile(SchemaSet.defaultPath);
  late ContentFixture fx;

  Map<String, dynamic> t(String ar) => {'ar': ar};
  Map<String, dynamic> paragraph() => {
    'type': 'paragraph',
    'text': t('نص'),
    'reliability': 'established',
    'citations': [
      {
        'sourceId': 'quran',
        'locatorStatus': 'complete',
        'quranRef': {'surah': 21, 'ayahFrom': 25},
      },
    ],
  };

  Map<String, dynamic> prophet(String id, List<String> sectionIds) => {
    'schemaVersion': 1,
    'id': id,
    'name': t('نبي'),
    'summary': t('ملخص'),
    'references': ['quran'],
    'sections': [
      for (final s in sectionIds)
        {
          'id': s,
          'title': t('مقطع'),
          'blocks': [paragraph()],
        },
    ],
    'review': {'status': 'draft', 'coverage': 'complete'},
  };

  setUp(() {
    fx = ContentFixture();
    fx.files['prophets/prophets.json'] = {
      'schemaVersion': 1,
      'title': t('قصص الأنبياء'),
      'subtitle': t('من آدم إلى محمد ﷺ'),
      'introduction': [paragraph()],
      'prophetIds': ['adam', 'yunus'],
      'methodology': t('منهج'),
      'references': ['quran'],
      'review': {'status': 'draft'},
    };
    fx.files['prophets/adam.json'] = prophet('adam', [
      'adam.creation',
      'adam.garden',
    ]);
    fx.files['prophets/yunus.json'] = prophet('yunus', ['yunus.whale']);
  });

  ValidationReport validate({ContentChannel channel = ContentChannel.draft}) =>
      validateContent(fx.toFiles(), schemas, channel: channel);

  Set<String> errors(ValidationReport r) => {
    for (final i in r.issues.where((i) => i.severity == Severity.error)) i.rule,
  };

  test('a valid section passes on the draft channel', () {
    final report = validate();
    expect(errors(report), isEmpty, reason: report.issues.join('\n'));
  });

  test('every prophet must be in the reading order', () {
    (fx.files['prophets/prophets.json']!['prophetIds'] as List).remove('yunus');
    expect(errors(validate()), {'V2'});
  });

  test('the reading order names only prophets that exist', () {
    (fx.files['prophets/prophets.json']!['prophetIds'] as List).add('nuh');
    expect(errors(validate()), {'V2'});
  });

  test("a passage id starts with its prophet's id", () {
    final sections = fx.files['prophets/yunus.json']!['sections'] as List;
    (sections.first as Map)['id'] = 'whale';
    expect(errors(validate()), {'V2'});
  });

  test('the file name matches the id', () {
    fx.files['prophets/jonah.json'] = fx.files.remove('prophets/yunus.json')!;
    expect(errors(validate()), contains('V2'));
  });

  test('a name carries no honorific: the app adds it', () {
    fx.files['prophets/adam.json']!['name'] = t('آدم عليه السلام');
    expect(errors(validate()), {'V5'});
  });

  test('the draft build ships the index and each prophet', () {
    final out = buildContent(
      fx.toFiles(),
      schemas,
      channel: ContentChannel.draft,
    ).outputs;
    final index = jsonDecode(out['prophets/index.json']!) as Map;
    expect(
      [for (final p in index['prophets'] as List) (p as Map)['id']],
      ['adam', 'yunus'],
    );
    expect((index['prophets'] as List).first['sectionCount'], 2);
    expect(
      out.keys,
      containsAll(['prophets/adam.json', 'prophets/yunus.json']),
    );
  });

  /// Approves the fixture's own items, so a published build can succeed.
  void approveBase() {
    for (final id in ['quran', 'hadith-a', 'bio-a']) {
      fx.approve('source', id, fx.source(id));
    }
    fx
      ..approve(
        'category',
        'cat-a',
        fx.list('categories.json', 'categories')[0] as Map<String, dynamic>,
      )
      ..approve(
        'event',
        'event-a',
        fx.list('events.json', 'events')[0] as Map<String, dynamic>,
      )
      ..approve('companion', 'comp-a', fx.companionA);
  }

  test('an unapproved section is left out of the published build', () {
    approveBase();
    final result = buildContent(
      fx.toFiles(),
      schemas,
      channel: ContentChannel.published,
    );
    expect(
      result.report.issues.where((i) => i.severity == Severity.error),
      isEmpty,
      reason: result.report.issues.join('\n'),
    );
    expect(result.outputs, contains('manifest.json'));
    expect(
      result.outputs.keys.where((k) => k.startsWith('prophets/')),
      isEmpty,
    );
  });

  test('approved prophets are published', () {
    approveBase();
    for (final id in ['adam', 'yunus']) {
      fx.approve('prophet', id, fx.files['prophets/$id.json']!);
    }
    fx.approve('prophets', 'prophets', fx.files['prophets/prophets.json']!);
    final result = buildContent(
      fx.toFiles(),
      schemas,
      channel: ContentChannel.published,
    );
    expect(
      result.report.issues.where((i) => i.severity == Severity.error),
      isEmpty,
      reason: result.report.issues.join('\n'),
    );
    expect(
      result.outputs.keys.where((k) => k.startsWith('prophets/')),
      unorderedEquals([
        'prophets/index.json',
        'prophets/adam.json',
        'prophets/yunus.json',
      ]),
    );
  });

  test('a journey reads prophet passages, and a step that reads a whole '
      'prophet asks about him', () {
    Map<String, dynamic> step(String id, List<(String, String)> refs) => {
      'id': 'prophet-steps.$id',
      'title': t('خطوة $id'),
      'framing': t('تمهيد $id'),
      'reflection': t('سؤال للتأمل $id'),
      'readings': [
        for (final (parent, target) in refs)
          {'type': 'prophetSection', 'targetId': target, 'parentId': parent},
      ],
    };
    // Four prophets with epithets, so each question has three wrong answers.
    const epithets = {
      'adam': 'أبو البشر',
      'nuh': 'أول الرسل',
      'musa': 'كليم الله',
      'yunus': 'ذو النون',
    };
    fx.files['prophets/nuh.json'] = prophet('nuh', ['nuh.ark']);
    fx.files['prophets/musa.json'] = prophet('musa', ['musa.call']);
    fx.files['prophets/prophets.json']!['prophetIds'] = epithets.keys.toList();
    for (final MapEntry(:key, :value) in epithets.entries) {
      fx.files['prophets/$key.json']!
        ..['name'] = t('نبي $key')
        ..['epithet'] = t(value);
    }
    fx.files['journeys/prophet-steps.json'] = {
      'schemaVersion': 1,
      'id': 'prophet-steps',
      'order': 1,
      'title': t('مع الأنبياء'),
      'description': t('وصف'),
      'review': {'status': 'draft', 'coverage': 'complete'},
      'steps': [
        step('whole', [('yunus', 'yunus.whale')]),
        step('part', [('adam', 'adam.creation')]),
      ],
    };
    final report = validate();
    expect(errors(report), isEmpty, reason: report.issues.join('\n'));
    expect(report.journeyQuestionCounts['prophet-steps.whole'], 2);
    expect(report.journeyQuestionCounts['prophet-steps.part'], 0);

    fx.files['journeys/prophet-steps.json']!['steps'][1]['readings'][0]['targetId'] =
        'adam.no-such-passage';
    expect(errors(validate()), contains('V2'));
    // A prophet passage names its prophet.
    (fx.files['journeys/prophet-steps.json']!['steps'][1]['readings'][0] as Map)
        .remove('parentId');
    expect(errors(validate()), contains('V1'));
  });
}
