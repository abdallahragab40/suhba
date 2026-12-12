// Fixture JSON is intentionally edited in place to test authoring errors.
// ignore_for_file: avoid_dynamic_calls
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/features/journeys/data/journey_dto.dart';
import 'package:suhba/shared/content/domain/content_target.dart';
import 'package:suhba/shared/content/domain/review.dart';

import '../../tool/src/content/builder.dart';
import '../../tool/src/content/issues.dart';
import '../../tool/src/content/schema_set.dart';
import '../../tool/src/content/validator.dart';
import 'content_fixture.dart';

void main() {
  final schemas = SchemaSet.fromFile(SchemaSet.defaultPath);
  late ContentFixture fx;
  late Map<String, dynamic> journey;
  late Map<String, dynamic> step;
  late Map<String, dynamic> reading;

  setUp(() {
    fx = ContentFixture();
    reading = {
      'type': 'companionSection',
      'parentId': 'comp-a',
      'targetId': 'comp-a.early',
    };
    step = {
      'id': 'journey-a.first',
      'title': {'ar': 'قراءة'},
      'readings': [reading],
    };
    journey = {
      'schemaVersion': 1,
      'id': 'journey-a',
      'order': 1,
      'title': {'ar': 'رحلة'},
      'description': {'ar': 'قراءات قصيرة'},
      'steps': [step],
      'review': {'status': 'draft', 'authoredBy': 'editor'},
    };
    fx.files['journeys/journey-a.json'] = journey;
  });

  ValidationReport validate() =>
      validateContent(fx.toFiles(), schemas, channel: ContentChannel.draft);

  test('journeys map references without copying their text', () {
    expect(validate().hasErrors, isFalse);
    expect(validate().journeyQuestionCounts, {'journey-a.first': 0});
    final domain = JourneyDto.fromJson(journey).toDomain();
    expect(
      domain.steps.single.readings.single.target,
      const ContentTarget.section('comp-a', 'comp-a.early'),
    );
    step['questions'] = <Object>[];
    expect(validate().issues.any((i) => i.rule == 'V1'), isTrue);
  });

  group('a question written for a passage', () {
    late Map<String, dynamic> question;
    late String passage;

    setUp(() {
      final section =
          ((fx.files['companions/comp-a.json']! as Map)['sections'] as List)
                  .firstWhere((s) => (s as Map)['id'] == 'comp-a.early')
              as Map;
      passage = (section['blocks'] as List)
          .map((b) => ((b as Map)['text'] as Map?)?['ar'])
          .whereType<String>()
          .first;
      question = {
        'id': 'journey-a.first.where',
        'prompt': {'ar': 'سؤال؟'},
        'answer': {'ar': 'أ'},
        'wrong': [
          {'ar': 'ب'},
          {'ar': 'ج'},
          {'ar': 'د'},
        ],
        'passage': 'comp-a.early',
        'evidence': {'ar': passage},
      };
      step['questions'] = [question];
    });

    Iterable<String> messages() => validate().issues.map((i) => i.message);

    test('is accepted, counted and shipped', () {
      expect(
        validate().issues
            .where((i) => i.file.startsWith('journeys/'))
            .map((i) => i.severity),
        isNot(contains(Severity.error)),
      );
      expect(validate().journeyQuestionCounts, {'journey-a.first': 1});
      final q = JourneyDto.fromJson(
        journey,
      ).toDomain().steps.single.questions.single;
      expect(q.reading.targetId, 'comp-a.early');
    });

    test('must quote its passage word for word, in whole words', () {
      question['evidence'] = {'ar': 'كلام ليس في الموضع'};
      expect(messages(), contains(contains('word for word')));
      question['evidence'] = {'ar': passage.substring(1)};
      expect(messages(), contains(contains('word for word')));
    });

    test('must be about a passage its step reads', () {
      question['passage'] = 'comp-a.other';
      expect(messages(), contains(contains('does not read')));
    });

    test('must offer four different answers', () {
      (question['wrong'] as List)[2] = {'ar': 'أ'};
      expect(messages(), contains(contains('repeats a choice')));
    });

    test('has an id of its own under its step', () {
      question['id'] = 'journey-a.where';
      expect(messages(), contains(contains('must start with')));
      question['id'] = 'journey-a.first.where';
      step['questions'] = [question, question];
      expect(messages(), contains(contains('Duplicate id')));
    });
  });

  test('every supported passage type resolves against the content', () {
    fx.addSeerah();
    for (final r in [
      reading,
      {'type': 'storyChapter', 'parentId': 'story-a', 'targetId': 'story-a.1'},
      {'type': 'seerahChapter', 'targetId': 'chapter-a'},
      {'type': 'seerahTopic', 'targetId': 'topic-a'},
    ]) {
      step['readings'] = [r];
      expect(validate().hasErrors, isFalse, reason: '$r');
      step['readings'] = [
        {...r, 'targetId': 'missing'},
      ];
      expect(validate().issues.any((i) => i.rule == 'V2'), isTrue);
    }
  });

  test(
    'schema rejects absent parents, empty readings and unexpected parents',
    () {
      reading.remove('parentId');
      expect(validate().issues.any((i) => i.rule == 'V1'), isTrue);
      reading['type'] = 'seerahChapter';
      reading['parentId'] = 'comp-a';
      expect(validate().issues.any((i) => i.rule == 'V1'), isTrue);
      step['readings'] = <Object>[];
      expect(validate().issues.any((i) => i.rule == 'V1'), isTrue);
    },
  );

  test('duplicate step ids and duplicate readings are rejected', () {
    journey['steps'] = [step, step];
    expect(validate().issues.any((i) => i.rule == 'V2'), isTrue);
    journey['steps'] = [step];
    step['readings'] = [reading, reading];
    expect(
      validate().issues.any((i) => i.message.contains('Duplicate reading')),
      isTrue,
    );
  });

  test(
    'build includes journeys in the manifest and strips editorial authorship',
    () {
      final result = buildContent(
        fx.toFiles(),
        schemas,
        channel: ContentChannel.draft,
      );
      expect(result.report.hasErrors, isFalse);
      final shipped =
          jsonDecode(result.outputs['journeys/journey-a.json']!) as Map;
      expect(shipped['review'], {
        'status': 'draft',
        'editorialFlags': <Object>[],
      });
      expect(result.outputs['index/journeys.json'], contains('journey-a'));
      expect(
        result.outputs['manifest.json'],
        contains('journeys/journey-a.json'),
      );
    },
  );

  test('order is required and must be unique', () {
    journey.remove('order');
    expect(validate().issues.any((i) => i.rule == 'V1'), isTrue);

    journey['order'] = 1;
    fx.files['journeys/journey-b.json'] = {
      ...journey,
      'id': 'journey-b',
      'steps': [
        {...step, 'id': 'journey-b.first'},
      ],
    };
    final dup = validate();
    expect(
      dup.issues.where((i) => i.rule == 'V2').map((i) => i.message),
      contains(contains('already used by "journey-a"')),
    );
  });

  test('the index lists journeys by order, not by id', () {
    journey['order'] = 2;
    fx.files['journeys/journey-b.json'] = {
      ...journey,
      'id': 'journey-b',
      'order': 1,
      'steps': [
        {...step, 'id': 'journey-b.first'},
      ],
    };
    final result = buildContent(
      fx.toFiles(),
      schemas,
      channel: ContentChannel.draft,
    );
    expect(result.report.hasErrors, isFalse, reason: '${result.report}');
    final index = jsonDecode(result.outputs['index/journeys.json']!) as Map;
    expect(index['journeyIds'], ['journey-b', 'journey-a']);
  });

  test('an approved journey cannot publish a draft passage', () {
    fx.approve('journey', 'journey-a', journey);
    final result = validateContent(
      fx.toFiles(),
      schemas,
      channel: ContentChannel.published,
    );
    expect(
      result.issues.any(
        (i) => i.rule == 'V11' && i.message.contains('journey passage'),
      ),
      isTrue,
    );
    expect(result.tree.journeys.single.isApproved, isTrue);
    // Editing its framing invalidates the approval hash too.
    step['framing'] = {'ar': 'اقرأ وتأمل'};
    expect(validate().issues.any((i) => i.rule == 'V7'), isTrue);
  });

  test('each step needs its own framing and reflection (E5)', () {
    bool pending() => validate().issues.any(
      (i) => i.rule == 'V9' && i.message.contains('framing line'),
    );
    expect(pending(), isTrue);
    step
      ..['framing'] = {'ar': 'تقرأ في هذه الخطوة عن النشأة.'}
      ..['reflection'] = {'ar': 'ما الذي بقي معك من هذه القراءة؟'};
    expect(pending(), isFalse);
    expect(validate().hasErrors, isFalse);

    (journey['steps'] as List).add({
      ...step,
      'id': 'journey-a.second',
      'framing': {'ar': 'خطوة ثانية.'},
    });
    final repeated = validate().issues.where((i) => i.rule == 'V5');
    expect(repeated.single.message, contains('journey-a.first'));
  });
}
