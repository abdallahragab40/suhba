import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/core/text/arabic_normalizer.dart';
import 'package:suhba/features/quiz/domain/quiz_generator.dart';
import 'package:suhba/features/quiz/domain/quiz_question.dart';
import 'package:suhba/features/quiz/presentation/quiz_providers.dart';
import 'package:suhba/shared/content/domain/atlas.dart';
import 'package:suhba/shared/content/domain/companion.dart';
import 'package:suhba/shared/content/domain/prophets.dart';

import '../../helpers/app_harness.dart';

/// The quiz is generated from the content, so these tests check every
/// question it can ask against the content itself: one right answer, three
/// distinct wrong ones, and the right one really right.
void main() {
  late QuizContent content;

  setUpAll(() async {
    final app = AppUnderTest();
    content = await app.container.read(quizContentProvider.future);
  });

  String text(QuizChoice c) => switch (c) {
    TextChoice(:final text) => text.ar,
    DateChoice(:final date) => '${date.era.name} ${date.hijriYear}',
  };

  Companion companionNamed(String name) =>
      content.companions.firstWhere((c) => c.name.ar == name);
  bool isCompanion(QuizChoice c) =>
      c is TextChoice && content.companions.any((o) => o.name == c.text);

  Prophet? prophetNamed(String name) => content.prophets
      .where((p) => '${p.name.ar} عليه السلام' == name)
      .firstOrNull;
  bool samePeople(String a, String b) {
    final x = ArabicNormalizer.normalize(a);
    final y = ArabicNormalizer.normalize(b);
    return x.contains(y) || y.contains(x);
  }

  /// How many of [q]'s choices satisfy [right].
  int rightCount(QuizQuestion q, bool Function(QuizChoice) right) =>
      q.choices.where(right).length;

  test('every kind has questions, and each has exactly one right answer', () {
    final generator = QuizGenerator(content, random: Random(1));
    for (final kind in QuizKind.values) {
      final questions = generator.questionsOf(kind);
      expect(questions, isNotEmpty, reason: '$kind has no questions');
      for (final q in questions) {
        final where = '${q.key}: ${q.choices.map(text).join(' / ')}';
        expect(q.choices, hasLength(QuizGenerator.choiceCount), reason: where);
        expect(q.choices.toSet(), hasLength(q.choices.length), reason: where);
        expect(q.correct, inInclusiveRange(0, q.choices.length - 1));

        bool Function(QuizChoice) right;
        switch (kind) {
          case QuizKind.companionByKunya:
            right = (c) =>
                isCompanion(c) && companionNamed(text(c)).kunya == q.subject;
          case QuizKind.kunyaOfCompanion:
            final kunya = companionNamed(q.subject!.ar).kunya!.ar;
            right = (c) => text(c) == kunya;
          case QuizKind.companionByTitle:
            right = (c) =>
                isCompanion(c) &&
                companionNamed(text(c)).titles.any(
                  (t) =>
                      t.ar.contains(q.subject!.ar) ||
                      q.subject!.ar.contains(t.ar),
                );
          case QuizKind.deathPlace:
            final place = companionNamed(q.subject!.ar).deathPlace!.ar;
            right = (c) => place.split('،').first.trim() == text(c);
          case QuizKind.memberOfCategory:
            final category = content.categories.firstWhere(
              (c) => c.name == q.subject,
            );
            expect(category.complete, isTrue, reason: where);
            for (final c in q.choices) {
              expect(
                category.contested,
                isNot(contains(companionNamed(text(c)).id)),
                reason: '$where: a disputed member is offered',
              );
            }
            right = (c) => companionNamed(
              text(c),
            ).memberships.any((m) => m.categoryId == category.id);
          case QuizKind.fatherOf || QuizKind.motherOf:
            final type = kind == QuizKind.fatherOf
                ? RelationType.father
                : RelationType.mother;
            final parent = companionNamed(
              q.subject!.ar,
            ).relations.firstWhere((r) => r.type == type).person.displayName.ar;
            right = (c) => text(c).replaceAll(' ﷺ', '') == parent;
          case QuizKind.companionInStory:
            final story = content.stories.firstWhere(
              (s) => s.title == q.subject,
            );
            right = (c) =>
                story.companionIds.contains(companionNamed(text(c)).id);
          case QuizKind.eventYear:
            final event = content.events.firstWhere((e) => e.name == q.subject);
            right = (c) =>
                c is DateChoice &&
                c.date.era == event.date.era &&
                c.date.hijriYear == event.date.hijriYear;
          case QuizKind.earliestEvent:
            final events = [
              for (final c in q.choices)
                content.events.firstWhere((e) => e.name.ar == text(c)),
            ];
            final first =
                (events..sort((a, b) => a.date.compareTo(b.date))).first;
            right = (c) => text(c) == first.name.ar;
          case QuizKind.eventPlace:
            final event = content.events.firstWhere((e) => e.name == q.subject);
            final place = content.places[event.placeIds.single]!.name.ar;
            right = (c) => text(c) == place;
          case QuizKind.eventAtPlace:
            final place = content.places.values.firstWhere(
              (p) => p.name == q.subject,
            );
            right = (c) => content.events.any(
              (e) => e.name.ar == text(c) && e.placeIds.contains(place.id),
            );
          case QuizKind.earliestChapter:
            final first = content.chapters
                .where((ch) => q.choices.contains(TextChoice(ch.title)))
                .reduce((a, b) => a.number < b.number ? a : b);
            right = (c) => text(c) == first.title.ar;
          case QuizKind.prophetByEpithet:
            right = (c) => prophetNamed(text(c))?.epithet == q.subject;
          case QuizKind.epithetOfProphet:
            final epithet = prophetNamed(q.subject!.ar)!.epithet!.ar;
            right = (c) => text(c) == epithet;
          case QuizKind.peopleOfProphet:
            final people = prophetNamed(q.subject!.ar)!.sentTo!.ar;
            right = (c) => samePeople(text(c), people);
          case QuizKind.prophetOfPeople:
            right = (c) => switch (prophetNamed(text(c))?.sentTo) {
              final people? => samePeople(people.ar, q.subject!.ar),
              null => false,
            };
            expect(
              content.prophets.where(
                (p) =>
                    p.sentTo != null && samePeople(p.sentTo!.ar, q.subject!.ar),
              ),
              hasLength(1),
              reason: '$where: more than one prophet was sent to them',
            );
          case QuizKind.earliestStoryStep:
            final visual =
                content.visuals[q.provenance!.field.split(':').last]!;
            final steps = (visual.data as SequenceData).steps;
            final indices = [
              for (final c in q.choices)
                steps.indexWhere((s) => s.title.ar == text(c)),
            ];
            expect(indices, isNot(contains(-1)), reason: where);
            for (final i in indices) {
              expect(steps[i].orderUncertain, isFalse, reason: where);
            }
            final first = indices.reduce(min);
            right = (c) => text(c) == steps[first].title.ar;
          case QuizKind.passage:
            final written = [
              for (final j in content.journeys)
                for (final s in j.steps)
                  for (final w in s.questions)
                    if ('passage:${w.id}' == q.key) w,
            ].single;
            expect(q.subject, written.prompt, reason: where);
            expect(q.explanation, written.evidence, reason: where);
            expect(q.route, written.reading.route, reason: where);
            right = (c) => text(c) == written.answer.ar;
        }
        expect(rightCount(q, right), 1, reason: where);
        expect(right(q.answer), isTrue, reason: where);
      }
    }
  });

  test('every category is used, and disputed members never appear', () {
    final generator = QuizGenerator(content, random: Random(8));
    final asked = {
      for (final q in generator.questionsOf(QuizKind.memberOfCategory))
        q.subject!.ar,
    };
    expect(asked, {for (final c in content.categories) c.name.ar});
  });

  test('wrong answers never repeat the right one in another form', () {
    final generator = QuizGenerator(content, random: Random(2));
    for (final q in generator.questionsOf(QuizKind.companionByTitle)) {
      // Zayd's title is part of Usamah's; they are never offered together.
      final names = q.choices.map(text).toSet();
      expect(
        names.containsAll({'زيد بن حارثة', 'أسامة بن زيد'}),
        isFalse,
        reason: q.key,
      );
    }
  });

  test('a story never offers, as a wrong answer, someone it names', () {
    // Each story text names these by first name, kunya in another case
    // or a namesake, not by their full name, and does not link them.
    const named = {
      'the-coastal-expedition': {'عمر بن الخطاب'}, // «عمر دخل عليه»
      'the-house-of-said-ibn-zayd': {'أبو بكر الصديق'}, // «بنت أبي بكر»
      'brotherhood-of-the-ansar': {'سعد بن أبي وقاص', 'سعد بن معاذ'},
    };
    for (var seed = 0; seed < 50; seed++) {
      final generator = QuizGenerator(content, random: Random(seed));
      final questions = generator.questionsOf(QuizKind.companionInStory);
      // Every linked companion is still asked about.
      expect(
        questions,
        hasLength(
          content.stories.fold<int>(0, (n, s) => n + s.companionIds.length),
        ),
      );
      for (final q in questions) {
        final story = content.stories.firstWhere((s) => s.title == q.subject);
        final names = q.choices.map(text).toSet();
        expect(
          names.intersection(named[story.id] ?? const {}),
          isEmpty,
          reason: q.key,
        );
      }
    }
  });

  test('a title is never asked when it gives the name away', () {
    final generator = QuizGenerator(content, random: Random(2));
    final titles = {
      for (final q in generator.questionsOf(QuizKind.companionByTitle))
        q.subject!.ar,
    };
    expect(titles, isNot(contains('طلحة الخير')));
    expect(titles, contains('الفاروق'));
  });

  test('rounds differ, mix kinds and keep to their mode', () {
    final a = QuizGenerator(content, random: Random(3)).round(QuizMode.mixed);
    final b = QuizGenerator(content, random: Random(4)).round(QuizMode.mixed);
    expect(a, hasLength(10));
    expect(a.map((q) => q.key).toSet(), hasLength(10));
    expect(a.map((q) => q.key).toSet(), isNot(b.map((q) => q.key).toSet()));
    expect(a.map((q) => q.kind).toSet().length, greaterThanOrEqualTo(6));

    for (final mode in [QuizMode.companions, QuizMode.seerah]) {
      final round = QuizGenerator(content, random: Random(5)).round(mode);
      expect(round, hasLength(10), reason: '$mode');
      expect(round.every((q) => q.kind.mode == mode), isTrue);
    }
  });

  test('questions written for a passage are never asked in a round, and '
      'review finds each by its key', () {
    final generator = QuizGenerator(content, random: Random(8));
    final written = generator.questionsOf(QuizKind.passage);
    expect(written, hasLength(92));
    expect(written.map((q) => q.key).toSet(), hasLength(92));
    final bank = generator.questionBank();
    expect(written.every((q) => bank[q.key]?.kind == q.kind), isTrue);
    for (var seed = 0; seed < 100; seed++) {
      final round = QuizGenerator(
        content,
        random: Random(seed),
      ).round(QuizMode.mixed, count: 60);
      expect(round.any((q) => q.kind == QuizKind.passage), isFalse);
    }
    // The right answer is not always in the same place.
    expect(written.map((q) => q.correct).toSet(), hasLength(4));
  });

  test('recently asked questions wait their turn', () {
    final generator = QuizGenerator(content, random: Random(6));
    final first = generator.round(QuizMode.mixed);
    final second = generator.round(
      QuizMode.mixed,
      recent: {for (final q in first) q.key},
    );
    expect(
      second.map((q) => q.key).toSet().intersection({
        for (final q in first) q.key,
      }),
      isEmpty,
    );
  });

  test('keys retain their facts and reading links across 1,000 rounds', () {
    final facts =
        <
          String,
          (QuizKind, String?, String, String?, String?, QuizProvenance?)
        >{};
    for (var seed = 0; seed < 1000; seed++) {
      final round = QuizGenerator(
        content,
        random: Random(seed),
      ).round(QuizMode.mixed);
      for (final q in round) {
        expect(q.route, isNotEmpty, reason: q.key);
        final origin = q.provenance!;
        expect(q.route, origin.route, reason: q.key);
        final sourceIds = switch (origin.type) {
          QuizSourceType.companion => content.companions.map((c) => c.id),
          QuizSourceType.story => content.stories.map((s) => s.id),
          QuizSourceType.event => content.events.map((e) => e.id),
          QuizSourceType.seerahChapter => content.chapters.map((c) => c.id),
          QuizSourceType.prophet => content.prophets.map((p) => p.id),
          // Only questions written for a passage cite a topic, and a round
          // never asks one.
          QuizSourceType.seerahTopic => const <String>[],
        };
        expect(sourceIds, contains(origin.recordId), reason: q.key);
        expect(q.explanation?.ar, isNotEmpty, reason: q.key);
        final fact = (
          q.kind,
          q.subject?.ar,
          text(q.answer),
          q.route,
          q.explanation?.ar,
          q.provenance,
        );
        final previous = facts.putIfAbsent(q.key, () => fact);
        expect(
          fact,
          previous,
          reason: '${q.key} changed meaning in round $seed',
        );
      }
    }
    expect(facts.length, greaterThan(100));
  });

  test('the prophets mode asks about every prophet with an epithet or a '
      'people, and saved story-order questions come back the same', () {
    final generator = QuizGenerator(content, random: Random(3));
    expect(content.prophets, hasLength(24));
    final asked = {
      for (final kind in QuizKind.values)
        if (kind.mode == QuizMode.prophets)
          for (final q in generator.questionsOf(kind)) q.provenance!.recordId,
    };
    for (final p in content.prophets) {
      if (p.epithet != null || p.sentTo != null) {
        expect(asked, contains(p.id), reason: p.id);
      }
    }
    final round = generator.round(QuizMode.prophets);
    expect(round, isNotEmpty);
    expect(round.every((q) => q.kind.mode == QuizMode.prophets), isTrue);
    for (final q in generator.questionsOf(QuizKind.earliestStoryStep)) {
      final again = QuizGenerator(
        content,
        random: Random(99),
      ).questionByKey(q.key);
      expect(again?.answer, q.answer, reason: q.key);
      expect(again?.choices.toSet(), q.choices.toSet(), reason: q.key);
    }
  });
}
