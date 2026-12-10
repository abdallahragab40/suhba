import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/features/prophets/domain/prophet_reading.dart';
import 'package:suhba/features/prophets/presentation/prophet_page.dart';
import 'package:suhba/features/prophets/presentation/prophet_section_page.dart';
import 'package:suhba/features/prophets/presentation/prophets_hub_page.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/shared/content/domain/localized_text.dart';
import 'package:suhba/shared/content/domain/prophets.dart';
import 'package:suhba/shared/content/domain/review.dart';

import '../../../tool/src/content/builder.dart';
import '../../../tool/src/content/content_files.dart';
import '../../../tool/src/content/schema_set.dart';
import '../../helpers/app_harness.dart';
import '../../helpers/content_bundle.dart';

ProphetSummary _p(String id, int number, {int sections = 2}) => ProphetSummary(
  id: id,
  number: number,
  name: LocalizedText(ar: id),
  summary: const LocalizedText(ar: ''),
  review: const ReviewInfo(status: ReviewStatus.draft),
  sectionCount: sections,
  wordCount: 100,
);

ReadingProgress _read(
  String prophet,
  String passage, {
  bool completed = true,
  int day = 1,
}) => ReadingProgress(
  target: ProgressTarget.prophetSection,
  targetId: passage,
  parentId: prophet,
  fraction: completed ? 1 : 0.4,
  completed: completed,
  contentVersion: '0.6.0',
  updatedAt: DateTime(2026, 12, day),
);

void main() {
  group('reading', () {
    final prophets = [
      _p('adam', 1),
      _p('idris', 2, sections: 1),
      _p('yunus', 3),
    ];

    test('nothing read: nowhere to resume', () {
      expect(resumeProphets(prophets, prophetsReading([], prophets)), isNull);
    });

    test('only prophet passages count, and only for listed prophets', () {
      final read = prophetsReading([
        _read('adam', 'adam.a'),
        _read('nuh', 'nuh.a'),
        _read('adam', 'adam.b', completed: false, day: 2),
        _read(
          'abu-bakr',
          'abu-bakr.a',
        ).copyWith(target: ProgressTarget.section),
      ], prophets);
      expect(read.keys, ['adam']);
      expect(read['adam']!.completed, 1);
      expect(read['adam']!.finished, isFalse);
      expect(read['adam']!.unfinished?.targetId, 'adam.b');
      expect(read['adam']!.updatedAt, DateTime(2026, 12, 2));
    });

    test('resumes the latest unfinished prophet at his part-read passage', () {
      final read = prophetsReading([
        _read('adam', 'adam.a', completed: false),
        _read('yunus', 'yunus.a', completed: false, day: 3),
      ], prophets);
      final (p, passage) = resumeProphets(prophets, read)!;
      expect(p.id, 'yunus');
      expect(passage, 'yunus.a');
    });

    test('a prophet begun but with nothing part-read resumes at his page', () {
      final read = prophetsReading([_read('adam', 'adam.a')], prophets);
      final (p, passage) = resumeProphets(prophets, read)!;
      expect(p.id, 'adam');
      expect(passage, isNull);
    });

    test('after a finished prophet comes the next', () {
      final read = prophetsReading([
        _read('adam', 'adam.a'),
        _read('adam', 'adam.b'),
      ], prophets);
      expect(read['adam']!.finished, isTrue);
      final (p, passage) = resumeProphets(prophets, read)!;
      expect(p.id, 'idris');
      expect(passage, isNull);
    });

    test('all finished: nothing to resume', () {
      final read = prophetsReading([
        _read('adam', 'adam.a'),
        _read('adam', 'adam.b'),
        _read('idris', 'idris.a'),
        _read('yunus', 'yunus.a'),
        _read('yunus', 'yunus.b'),
      ], prophets);
      expect(resumeProphets(prophets, read), isNull);
    });
  });

  group('screens', () {
    // The real content/ built on the draft channel: the pilot is not yet
    // approved, so the committed (published) build leaves it out.
    late Map<String, String> draft;
    setUpAll(() {
      final out = buildContent(
        ContentFiles.fromDirectory(Directory('content')),
        SchemaSet.fromFile(SchemaSet.defaultPath),
        channel: ContentChannel.draft,
      ).outputs;
      draft = {for (final e in out.entries) 'assets/content/${e.key}': e.value};
    });

    MemoryAssetBundle draftBundle() =>
        MemoryAssetBundle.builtContent()..files.addAll(draft);

    void tall(WidgetTester tester) {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(430, 4000);
      addTearDown(tester.view.reset);
    }

    testApp('without the section, the tab says it is being prepared', (
      tester,
    ) async {
      await AppUnderTest(
        bundle: MemoryAssetBundle.builtContent()
          ..files.removeWhere((k, _) => k.contains('/prophets/')),
        location: '/prophets',
      ).pump(tester);
      expect(find.byType(ProphetsHubPage), findsOneWidget);
      expect(find.text('قصص الأنبياء قيد الإعداد'), findsOneWidget);
    });

    testApp('the hub lists the chain and ends with the seal of the prophets', (
      tester,
    ) async {
      tall(tester);
      await AppUnderTest(
        bundle: draftBundle(),
        location: '/prophets',
      ).pump(tester);
      expect(find.text('قصص الأنبياء'), findsWidgets);
      expect(find.text('سلسلة الأنبياء'), findsOneWidget);
      for (final name in ['آدم', 'إدريس', 'يونس']) {
        expect(find.textContaining(name), findsWidgets, reason: name);
      }
      expect(find.text('محمد رسول الله ﷺ'), findsOneWidget);

      await tester.tap(find.text('ابدأ القصص'));
      await tester.pumpAndSettle();
      expect(find.byType(ProphetPage), findsOneWidget);
      expect(find.textContaining('أبو البشر'), findsWidgets);
    });

    testApp('a prophet opens at his first passage, then the next', (
      tester,
    ) async {
      tall(tester);
      final app = AppUnderTest(
        bundle: draftBundle(),
        location: '/prophets/yunus',
      );
      await app.pump(tester);
      expect(find.byType(ProphetPage), findsOneWidget);
      expect(find.textContaining('ذو النون'), findsWidgets);

      await tester.tap(find.text('ابدأ القصة'));
      await tester.pumpAndSettle();
      expect(find.byType(ProphetSectionPage), findsOneWidget);
      expect(app.location, '/prophets/yunus/sections/yunus.whale');
      expect(find.text('في بطن الحوت'), findsWidgets);

      final next = find.text('المقطع التالي');
      await tester.scrollUntilVisible(
        next,
        400,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(app.location, '/prophets/yunus/sections/yunus.rescue');
      expect(find.text('النجاة وإيمان قومه'), findsWidgets);
    });

    testApp('«في سطور» opens the passage each line comes from', (tester) async {
      tall(tester);
      final app = AppUnderTest(
        bundle: draftBundle(),
        location: '/prophets/yunus',
      );
      await app.pump(tester);
      expect(find.textContaining('في سطور', findRichText: true), findsWidgets);
      final line = find.textContaining('فابتلعه الحوت');
      expect(line, findsOneWidget);
      // The line is read aloud, so it quotes no verse.
      expect((tester.widget<Text>(line).data ?? '').contains('﴿'), isFalse);

      await tester.tap(line);
      await tester.pumpAndSettle();
      expect(app.location, '/prophets/yunus/sections/yunus.whale');
    });

    testApp('an unknown prophet is not found', (tester) async {
      await AppUnderTest(
        bundle: draftBundle(),
        location: '/prophets/no-such-prophet',
      ).pump(tester);
      expect(find.byType(ProphetPage), findsOneWidget);
      expect(find.textContaining('آدم'), findsNothing);
    });
  });
}
