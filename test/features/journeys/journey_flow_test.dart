import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/router/routes.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/share/share_service.dart';
import 'package:suhba/features/journeys/data/journey_reconciliation.dart';
import 'package:suhba/features/journeys/domain/journey_import.dart';
import 'package:suhba/features/journeys/domain/journey_progress.dart';
import 'package:suhba/features/journeys/presentation/journey_providers.dart';
import 'package:suhba/features/personal_data/data/file_opener.dart';
import 'package:suhba/features/personal_data/domain/reading_data_archive.dart';
import 'package:suhba/features/personal_data/presentation/reading_data_transfer.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/review/presentation/review_providers.dart';
import 'package:suhba/shared/content/providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/journey_bundle.dart';
import '../../helpers/recording_share.dart';

class _Opener implements FileOpener {
  _Opener(this.text);
  String text;

  @override
  Future<String?> openJsonText() async => text;
}

void main() {
  const id = 'meet-the-companions';
  testApp(
    'removed readings skip a step without losing its history; corrupt content does not',
    (tester) async {
      final original = AppUnderTest(bundle: journeyBundle());
      final actions = original.container.read(journeyActionsProvider);
      await actions.start(id);
      final repo = original.container.read(journeyRepositoryProvider);
      final enrollment = (await repo.enrollments()).single;
      final old = JourneyStepProgress(
        journeyId: id,
        stepId: '$id.first',
        startedAt: enrollment.startedAt,
        updatedAt: enrollment.startedAt,
        completedAt: enrollment.startedAt,
        answeredKeys: const {'story:the-cave:abu-bakr'},
      );
      await repo.saveStep(old);
      final brokenBundle = journeyBundle();
      brokenBundle.files['assets/content/stories/the-cave.json'] =
          '{"schemaVersion":2,"id":7}';
      final broken = AppUnderTest(
        bundle: brokenBundle,
        database: original.database,
      );
      final failed = await reconcileJourneys(
        content: broken.container.read(contentRepositoryProvider),
        journeys: repo,
        clock: broken.container.read(clockProvider),
      );
      expect(failed, 1);
      expect((await repo.steps()).single.skipped, isFalse);
      final removedBundle = journeyBundle();
      removedBundle.editJson('assets/content/stories/the-cave.json', (j) {
        j['chapters'] = (j['chapters'] as List<Object?>)
            .cast<Map<String, dynamic>>()
            .where((c) => c['id'] != 'the-cave.2')
            .toList();
      });
      final updated = AppUnderTest(
        bundle: removedBundle,
        database: original.database,
      );
      final runtime = await updated.container.read(
        journeyRuntimeProvider(id).future,
      );
      final restored = (await repo.steps()).single;
      expect(restored.skipped, isTrue);
      expect(restored.completedAt, old.completedAt);
      expect(restored.answeredKeys, old.answeredKeys);
      expect(runtime.unlocked('$id.second', await repo.steps()), isTrue);
      // The retained row remains part of a 2.0 export.
      expect(
        (await updated.container.read(readingDataTransferProvider).snapshot())
            .journeySteps
            .single
            .skipped,
        isTrue,
      );
    },
  );

  testApp(
    'reading through the existing readers enables questions and completion',
    (tester) async {
      final app = AppUnderTest(
        bundle: journeyBundle(),
        location: AppRoutes.journeyStep(id, '$id.first'),
      );
      await app.container.read(journeyActionsProvider).start(id);
      await app.pump(tester);
      final runtime = await app.container.read(
        journeyRuntimeProvider(id).future,
      );
      for (final r in runtime.readings['$id.first']!.nonNulls) {
        await tester.ensureVisible(find.text(r.title.ar));
        await tester.tap(find.text(r.title.ar));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text('أنهيتُ القراءة'));
        await tester.tap(find.text('أنهيتُ القراءة'));
        await tester.pumpAndSettle();
        app.router.pop();
        await tester.pumpAndSettle();
      }
      final questions = runtime.questions['$id.first']!;
      expect(questions, isNotEmpty);
      for (final (i, q) in questions.indexed) {
        // The first answer is wrong, the others right: each says which.
        final pick = i == 0 ? (q.correct + 1) % q.choices.length : q.correct;
        final choice = find.byKey(ValueKey('journey-answer:${q.key}:$pick'));
        // Choices are shuffled and the list builds lazily: scroll until the
        // one to tap is built and on screen.
        await tester.scrollUntilVisible(
          choice,
          120,
          scrollable: find
              .byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              )
              .first,
        );
        await tester.pumpAndSettle();
        await tester.tap(choice);
        await tester.pumpAndSettle();
      }
      expect(find.text('ليست هذه'), findsOneWidget);
      expect(find.text('أحسنت!'), findsNWidgets(questions.length - 1));
      final complete = find.byKey(const ValueKey('complete-journey-step'));
      await tester.ensureVisible(complete);
      expect(tester.widget<FilledButton>(complete).onPressed, isNotNull);
      await tester.tap(complete);
      await tester.pumpAndSettle();
      final progress =
          (await app.container.read(journeyRepositoryProvider).steps()).single;
      expect(progress.completedAt, isNotNull);
      expect(progress.answeredKeys, isNotEmpty);
    },
  );
  // A step not begun says «ابدأ القراءة»; once a reading is part-read,
  // «تابع القراءة».
  for (final partRead in [false, true]) {
    testApp('the step reading button, ${partRead ? 'part-read' : 'unread'}', (
      tester,
    ) async {
      final app = AppUnderTest(
        bundle: journeyBundle(),
        location: AppRoutes.journeyStep(id, '$id.first'),
      );
      await app.container.read(journeyActionsProvider).start(id);
      if (partRead) {
        final runtime = await app.container.read(
          journeyRuntimeProvider(id).future,
        );
        final ref = runtime.readings['$id.first']!.nonNulls.first.ref;
        await app.container
            .read(readingProgressRepositoryProvider)
            .save(
              ReadingProgress(
                target: ref.progressTarget,
                targetId: ref.targetId,
                parentId: ref.parentId ?? '',
                fraction: 0.4,
                completed: false,
                contentVersion: '1',
                updatedAt: DateTime(2026, 11, 20),
              ),
            );
      }
      await app.pump(tester);
      final button = find.ancestor(
        of: find.text(partRead ? 'تابع القراءة' : 'ابدأ القراءة'),
        matching: find.byType(FilledButton),
      );
      expect(button, findsOneWidget);
      expect(
        find.text(partRead ? 'ابدأ القراءة' : 'تابع القراءة'),
        findsNothing,
      );
    });
  }

  testApp('all launch journeys resolve offline and finish in order', (
    tester,
  ) async {
    final app = AppUnderTest();
    final journeys = await app.container.read(journeysProvider.future);
    expect(
      {for (final j in journeys) j.id: j.steps.length},
      {
        'meet-the-companions': 14,
        'moments-and-lessons': 10,
        'seerah-in-thirty-steps': 30,
        'start-here': 5,
        'family-tales': 8,
        'with-the-prophets': 10,
      },
    );
    final actions = app.container.read(journeyActionsProvider);
    for (final journey in journeys) {
      final runtime = await app.container.read(
        journeyRuntimeProvider(journey.id).future,
      );
      expect(runtime.readings.values.expand((r) => r).contains(null), isFalse);
      await actions.start(journey.id);
      for (final step in journey.steps) {
        if (journey.id == 'meet-the-companions' &&
            step == journey.steps.first) {
          await expectLater(
            actions.complete(runtime, step.id),
            throwsStateError,
          );
        }
        for (final r in step.readings) {
          await app.container
              .read(readingProgressRepositoryProvider)
              .save(
                ReadingProgress(
                  target: r.progressTarget,
                  targetId: r.targetId,
                  parentId: r.parentId ?? 'seerah',
                  fraction: 1,
                  completed: true,
                  contentVersion: '0.3.0',
                  updatedAt: DateTime(2026, 10, 9),
                ),
              );
        }
        // Every step asks something, but for the family's tales, which stay
        // with their reflection.
        final asked = runtime.questions[step.id]!.length;
        if (journey.id == 'family-tales') {
          expect(asked, 0, reason: step.id);
          expect(step.reflection, isNotNull, reason: step.id);
        } else {
          expect(asked, inInclusiveRange(2, 3), reason: step.id);
        }
        for (final q in runtime.questions[step.id]!) {
          await actions.answer(
            runtime,
            step.id,
            q.key,
            (q.correct + 1) % q.choices.length,
          );
        }
        await actions.complete(runtime, step.id);
      }
    }
    final repo = app.container.read(journeyRepositoryProvider);
    expect(
      (await repo.steps()).where((s) => s.completedAt != null),
      hasLength(77),
    );
    expect(await repo.enrollments(), hasLength(6));
  });

  testApp(
    'wrong answers count, duplicate taps do not add history, pause and restart are isolated',
    (tester) async {
      final app = AppUnderTest(bundle: journeyBundle());
      final runtime = await app.container.read(
        journeyRuntimeProvider(id).future,
      );
      final actions = app.container.read(journeyActionsProvider);
      final repo = app.container.read(journeyRepositoryProvider);
      final first = runtime.journey.steps.first;
      await actions.start(id);
      await actions.start('moments-and-lessons');
      await expectLater(
        actions.complete(runtime, runtime.journey.steps.last.id),
        throwsStateError,
      );
      for (final r in first.readings) {
        await app.container
            .read(readingProgressRepositoryProvider)
            .save(
              ReadingProgress(
                target: r.progressTarget,
                targetId: r.targetId,
                parentId: r.parentId!,
                fraction: 1,
                completed: true,
                contentVersion: '0.3.0',
                updatedAt: DateTime(2026, 10, 9),
              ),
            );
      }
      await actions.pause(id, true);
      await expectLater(actions.complete(runtime, first.id), throwsStateError);
      await actions.pause(id, false);
      expect(runtime.questions[first.id], isNotEmpty);
      await expectLater(actions.complete(runtime, first.id), throwsStateError);
      for (final q in runtime.questions[first.id]!) {
        final wrong = (q.correct + 1) % q.choices.length;
        await actions.answer(runtime, first.id, q.key, wrong);
        await actions.answer(runtime, first.id, q.key, wrong);
      }
      await actions.complete(runtime, first.id);
      final review =
          (await app.container.read(reviewRepositoryProvider).all()).first;
      expect(review.timesWrong, 1);
      expect(review.dueOn, DateTime.utc(2026, 10, 10));
      expect(
        runtime.unlocked(runtime.journey.steps.last.id, await repo.steps()),
        isTrue,
      );
      await actions.restart(id);
      expect((await repo.steps()).where((s) => s.journeyId == id), isEmpty);
      expect(await repo.enrollments(), hasLength(2));
      expect(
        await app.container.read(readingProgressRepositoryProvider).all(),
        isNotEmpty,
      );
      expect(
        await app.container.read(reviewRepositoryProvider).all(),
        isNotEmpty,
      );
    },
  );

  testApp(
    'journey-only export imports to a fresh database and an old attempt cannot undo restart',
    (tester) async {
      final app = AppUnderTest(bundle: journeyBundle());
      await app.container.read(journeyActionsProvider).start(id);
      await app.container.read(journeyActionsProvider).pause(id, true);
      final localRepo = app.container.read(journeyRepositoryProvider);
      final localEnrollment = (await localRepo.enrollments()).single;
      await localRepo.saveStep(
        JourneyStepProgress(
          journeyId: id,
          stepId: '$id.first',
          startedAt: localEnrollment.startedAt,
          updatedAt: localEnrollment.updatedAt,
          completedAt: localEnrollment.updatedAt,
          answeredKeys: const {'story:the-cave:abu-bakr'},
        ),
      );
      final archive =
          (decodeArchive(
                    encodeArchive(
                      await app.container
                          .read(readingDataTransferProvider)
                          .snapshot(),
                    ),
                  )
                  as ArchiveDecoded)
              .archive;
      final fresh = AppUnderTest(bundle: journeyBundle());
      await fresh.container
          .read(readingDataTransferProvider)
          .apply(
            planImport(
              localBookmarks: const [],
              localProgress: const [],
              archive: archive,
            ),
          );
      final repo = fresh.container.read(journeyRepositoryProvider);
      expect((await repo.enrollments()).single.paused, isTrue);
      expect((await repo.steps()).single.completedAt, isNotNull);
      expect((await repo.steps()).single.answeredKeys, {
        'story:the-cave:abu-bakr',
      });

      await fresh.container.read(journeyActionsProvider).restart(id);
      final plan = planImport(
        localBookmarks: const [],
        localProgress: const [],
        localJourneys: await repo.enrollments(),
        localJourneySteps: await repo.steps(),
        archive: archive,
      );
      expect(plan.isEmpty, isTrue);
      final bad = jsonDecode(encodeArchive(archive)) as Map<String, dynamic>;
      bad['journeySteps'] = [
        {
          'journeyId': id,
          'stepId': '$id.first',
          'startedAt': '2026-01-01T00:00:00Z',
          'updatedAt': '2026-10-09T00:00:00Z',
          'skipped': false,
          'answeredKeys': <String>[],
        },
      ];
      expect(decodeArchive(jsonEncode(bad)), isA<ArchiveRejected>());
    },
  );

  testApp(
    'a journey started again elsewhere asks before it replaces the steps done here',
    (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(600, 2400);
      addTearDown(tester.view.reset);
      final started = DateTime.utc(2026, 10);
      final restarted = DateTime.utc(2026, 10, 5);
      JourneyEnrollment attempt(DateTime at) => JourneyEnrollment(
        journeyId: id,
        startedAt: at,
        updatedAt: at,
        paused: false,
      );
      String file(DateTime at) => encodeArchive(
        ReadingDataArchive(
          bookmarks: const [],
          progress: const [],
          exportedAt: DateTime.utc(2026, 10, 8),
          journeys: [attempt(at)],
        ),
      );
      final opener = _Opener(file(restarted));
      final share = RecordingShare();
      final app = AppUnderTest(
        bundle: journeyBundle(),
        location: AppRoutes.settings,
        overrides: [
          fileOpenerProvider.overrideWithValue(opener),
          shareServiceProvider.overrideWithValue(share),
        ],
      );
      final repo = app.container.read(journeyRepositoryProvider);
      await repo.saveEnrollment(attempt(started));
      for (final step in ['first', 'second']) {
        await repo.saveStep(
          JourneyStepProgress(
            journeyId: id,
            stepId: '$id.$step',
            startedAt: started,
            updatedAt: started,
            completedAt: started,
          ),
        );
      }
      Future<String> rows() async => encodeArchive(
        ReadingDataArchive(
          bookmarks: const [],
          progress: const [],
          exportedAt: started,
          journeys: await repo.enrollments(),
          journeySteps: await repo.steps(),
        ),
      );
      final before = await rows();
      await app.pump(tester);
      Future<void> open() async {
        await tester.tap(find.text('استيراد بيانات القراءة'));
        await tester.pumpAndSettle();
      }

      await open();
      expect(
        find.textContaining('سيحلّ التقدّم الموجود في الملف محلّ تقدّمك'),
        findsOneWidget,
      );
      expect(find.textContaining('ستفقد خطوتين'), findsOneWidget);
      expect(find.textContaining('لا يُحذف شيء'), findsNothing);
      expect(find.textContaining('سيُضاف من المحفوظات'), findsNothing);
      await tester.tap(find.text('إلغاء'));
      await tester.pumpAndSettle();
      expect(await rows(), before);

      // Exported first, then asked again.
      await open();
      await tester.tap(find.text('تصدير بياناتي أولًا'));
      await tester.pumpAndSettle();
      final backup = decodeArchive(share.files.single.content);
      expect((backup as ArchiveDecoded).archive.journeySteps, hasLength(2));
      expect(await rows(), before);
      await tester.tap(find.text('استبدال ومتابعة'));
      await tester.pumpAndSettle();
      expect(find.text('تم الاستيراد.'), findsOneWidget);
      expect((await repo.enrollments()).single.startedAt, restarted);
      expect(await repo.steps(), isEmpty);

      // The same file again, then the older attempt: neither changes a thing.
      final after = await rows();
      for (final text in [file(restarted), share.files.single.content]) {
        opener.text = text;
        ScaffoldMessenger.of(
          tester.element(find.text('استيراد بيانات القراءة')),
        ).clearSnackBars();
        await tester.pumpAndSettle();
        await open();
        expect(find.textContaining('لا جديد في هذا الملف'), findsOneWidget);
        expect(await rows(), after);
      }
    },
  );

  test('only steps the reader worked on count as replaced', () {
    final started = DateTime.utc(2026, 10);
    JourneyEnrollment attempt(DateTime at) => JourneyEnrollment(
      journeyId: id,
      startedAt: at,
      updatedAt: at,
      paused: false,
    );
    JourneyStepProgress step(
      String name, {
      DateTime? completedAt,
      bool skipped = false,
      Set<String> answers = const {},
    }) => JourneyStepProgress(
      journeyId: id,
      stepId: '$id.$name',
      startedAt: started,
      updatedAt: started,
      completedAt: completedAt,
      skipped: skipped,
      answeredKeys: answers,
    );
    List<ReplacedJourney> replaced(DateTime incoming) => mergeJourneys(
      local: [attempt(started)],
      localSteps: [
        step('done', completedAt: started),
        step('answered', answers: const {'q'}),
        step('gone', skipped: true),
      ],
      incoming: [attempt(incoming)],
      incomingSteps: const [],
    ).replaced;
    expect(replaced(DateTime.utc(2026, 10, 5)), [(journeyId: id, steps: 2)]);
    expect(replaced(started), isEmpty);
    expect(replaced(DateTime.utc(2026, 9)), isEmpty);
  });

  testApp('journeys can be opened from Explore and direct links stay locked', (
    tester,
  ) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(600, 2400);
    addTearDown(tester.view.reset);
    final app = AppUnderTest(location: AppRoutes.explore);
    await app.pump(tester);
    await tester.tap(find.text('الرحلات'));
    await tester.pumpAndSettle();
    expect(find.text('تعرّف على الصحابة'), findsOneWidget);
    await tester.tap(find.text('تعرّف على الصحابة'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('ابدأ الرحلة'));
    await tester.tap(find.text('ابدأ الرحلة'));
    await tester.pumpAndSettle();
    expect(app.location, AppRoutes.journeyStep(id, '$id.abu-bakr'));
    expect(find.text('قراءة الخطوة'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('complete-journey-step')),
      300,
      scrollable: find.byType(Scrollable).hitTestable().last,
    );
    expect(
      tester
          .widget<FilledButton>(
            find.byKey(const ValueKey('complete-journey-step')),
          )
          .onPressed,
      isNull,
    );
  });
}
