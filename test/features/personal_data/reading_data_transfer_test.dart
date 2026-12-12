import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:suhba/app/reconciliation/user_data_reconciliation.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/share/share_service.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/bookmarks/domain/bookmark.dart';
import 'package:suhba/features/bookmarks/presentation/bookmark_providers.dart';
import 'package:suhba/features/journeys/domain/journey_progress.dart';
import 'package:suhba/features/journeys/presentation/journey_providers.dart';
import 'package:suhba/features/personal_data/data/file_opener.dart';
import 'package:suhba/features/personal_data/domain/reading_data_archive.dart';
import 'package:suhba/features/personal_data/presentation/reading_data_transfer.dart';
import 'package:suhba/features/reading_progress/data/drift_reading_progress_repository.dart';
import 'package:suhba/features/reading_progress/domain/reading_progress.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/review/domain/leitner_scheduler.dart';
import 'package:suhba/features/review/presentation/review_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/content_bundle.dart';
import '../../helpers/recording_share.dart';

class _FakeOpener implements FileOpener {
  _FakeOpener(this.text);

  /// What the "chosen" file holds; null when the reader cancels.
  final String? text;

  @override
  Future<String?> openJsonText() async => text;
}

ReadingProgress _p(
  String id, {
  bool completed = false,
  double fraction = 0.4,
  int day = 1,
}) => ReadingProgress(
  target: ProgressTarget.section,
  targetId: id,
  parentId: 'abu-bakr',
  fraction: fraction,
  completed: completed,
  contentVersion: '0.1.0',
  updatedAt: DateTime.utc(2026, 10, day),
);

Bookmark _companion(String id) => Bookmark(
  target: BookmarkTarget.companion,
  targetId: id,
  createdAt: DateTime.utc(2026, 10, 2),
);

/// Fails every save, to interrupt an import part-way.
class _FailingProgress extends DriftReadingProgressRepository {
  _FailingProgress(super.db);

  @override
  Future<void> save(ReadingProgress progress) async =>
      throw StateError('disk full');
}

/// More data than one file may hold.
class _Huge extends ReadingDataTransfer {
  _Huge(super.ref);

  @override
  Future<ReadingDataArchive> snapshot() async => ReadingDataArchive(
    bookmarks: const [],
    progress: const [],
    exportedAt: DateTime.utc(2026, 12, 12),
    contentVersion: 'x' * ReadingDataArchive.maxBytes,
  );
}

/// E10: exporting and importing saved items and reading positions.
void main() {
  void tall(WidgetTester tester) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(600, 2400);
    addTearDown(tester.view.reset);
  }

  Future<AppUnderTest> settings(
    WidgetTester tester, {
    String? file,
    RecordingShare? share,
    List<Bookmark> bookmarks = const [],
    List<ReadingProgress> progress = const [],
  }) async {
    tall(tester);
    final app = AppUnderTest(
      location: '/settings',
      overrides: [
        fileOpenerProvider.overrideWithValue(_FakeOpener(file)),
        shareServiceProvider.overrideWithValue(share ?? RecordingShare()),
      ],
    );
    for (final b in bookmarks) {
      await app.container.read(bookmarkRepositoryProvider).restore(b);
    }
    for (final p in progress) {
      await app.container.read(readingProgressRepositoryProvider).save(p);
    }
    await app.pump(tester);
    return app;
  }

  Future<List<ReadingProgress>> positions(AppUnderTest app) =>
      app.container.read(readingProgressRepositoryProvider).all();
  Future<List<Bookmark>> saved(AppUnderTest app) =>
      app.container.read(bookmarkRepositoryProvider).all();

  String export({
    List<Bookmark> bookmarks = const [],
    List<ReadingProgress> progress = const [],
  }) => encodeArchive(
    ReadingDataArchive(
      bookmarks: bookmarks,
      progress: progress,
      exportedAt: DateTime.utc(2026, 10, 10),
    ),
  );

  testApp('export hands a dated JSON file to the share sheet', (tester) async {
    final share = RecordingShare();
    await settings(
      tester,
      share: share,
      bookmarks: [_companion('umar')],
      progress: [_p('abu-bakr.hijrah'), _p('abu-bakr.virtues', day: 2)],
    );
    await tester.tap(find.text('تصدير بيانات القراءة'));
    await tester.pumpAndSettle();

    final file = share.files.single;
    expect(file.name, 'suhba-reading-data-2026-10-09.json');
    expect(file.mimeType, 'application/json');
    final archive = (decodeArchive(file.content) as ArchiveDecoded).archive;
    expect(archive.bookmarks.single.targetId, 'umar');
    expect(archive.progress.map((p) => p.targetId), [
      'abu-bakr.virtues',
      'abu-bakr.hijrah',
    ]);
  });

  testApp('a file too large to import again is not shared', (tester) async {
    tall(tester);
    final share = RecordingShare();
    final app = AppUnderTest(
      location: '/settings',
      overrides: [
        shareServiceProvider.overrideWithValue(share),
        readingDataTransferProvider.overrideWith(_Huge.new),
      ],
    );
    await app.container
        .read(bookmarkRepositoryProvider)
        .restore(_companion('umar'));
    await app.pump(tester);
    await tester.tap(find.text('تصدير بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(share.files, isEmpty);
    expect(find.textContaining('الحدّ ١٦ ميغابايت'), findsOneWidget);
  });

  testApp('there is nothing to export on an empty device', (tester) async {
    await settings(tester);
    final tile = tester.widget<ListTile>(
      find.ancestor(
        of: find.text('تصدير بيانات القراءة'),
        matching: find.byType(ListTile),
      ),
    );
    expect(tile.enabled, isFalse);
  });

  testApp('import says what it will add, then adds it', (tester) async {
    final file = export(
      bookmarks: [_companion('umar')],
      progress: [_p('abu-bakr.hijrah'), _p('abu-bakr.virtues')],
    );
    final app = await settings(tester, file: file);
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(find.textContaining('عنصر واحد'), findsOneWidget);
    expect(find.textContaining('نصّان'), findsWidgets);
    expect(find.textContaining('لا يُحذف شيء'), findsWidgets);

    await tester.tap(find.widgetWithText(FilledButton, 'استيراد'));
    await tester.pumpAndSettle();
    expect(find.text('تم الاستيراد.'), findsOneWidget);
    final umar = (await saved(app)).single;
    expect((umar.target, umar.targetId), (BookmarkTarget.companion, 'umar'));
    // Saved with its original date, not the date of the import.
    expect(
      umar.createdAt.isAtSameMomentAs(_companion('umar').createdAt),
      isTrue,
    );
    expect((await positions(app)).map((p) => p.targetId), {
      'abu-bakr.hijrah',
      'abu-bakr.virtues',
    });
  });

  testApp('what could not be checked is checked at the next start', (
    tester,
  ) async {
    tall(tester);
    final chapter = ReadingProgress(
      target: ProgressTarget.chapter,
      targetId: 'the-cave.1',
      parentId: 'the-cave',
      fraction: 0.4,
      completed: false,
      contentVersion: '0.1.0',
      updatedAt: DateTime.utc(2026, 10),
    );
    final gone = ReadingProgress(
      target: ProgressTarget.chapter,
      targetId: 'the-cave.no-such-chapter',
      parentId: 'the-cave',
      fraction: 0.4,
      completed: false,
      contentVersion: '0.1.0',
      updatedAt: DateTime.utc(2026, 10),
    );
    final store = MemorySettingsStore();
    final file = export(
      bookmarks: [_companion('umar')],
      progress: [chapter, gone],
    );
    AppUnderTest start(MemoryAssetBundle bundle, [AppUnderTest? before]) =>
        AppUnderTest(
          location: '/settings',
          bundle: bundle,
          database: before?.database,
          settings: store,
          overrides: [fileOpenerProvider.overrideWithValue(_FakeOpener(file))],
        );
    String? checked() => store.getString(SettingsKeys.reconciledContent);

    final bundle = MemoryAssetBundle.builtContent();
    const cave = 'assets/content/stories/the-cave.json';
    final good = bundle.files[cave]!;
    final app = start(bundle);
    await app.pump(tester);
    expect(checked(), isNotEmpty, reason: 'checked at the start');

    bundle.files[cave] = '{}';
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'استيراد'));
    await tester.pumpAndSettle();
    expect(find.textContaining('سيُعاد التحقق'), findsOneWidget);
    expect(find.text('تم الاستيراد.'), findsNothing);
    expect(await positions(app), hasLength(2), reason: 'saved all the same');
    expect(checked(), isEmpty);

    bundle.files[cave] = good;
    final again = start(bundle, app);
    await again.pump(tester);
    await again.container.read(userDataReconciliationProvider.future);
    expect((await positions(again)).single.targetId, 'the-cave.1');
    expect((await saved(again)).single.targetId, 'umar');
    expect(checked(), isNotEmpty);
  });

  testApp('a failed import says that nothing changed', (tester) async {
    tall(tester);
    final store = MemorySettingsStore();
    final app = AppUnderTest(
      location: '/settings',
      settings: store,
      overrides: [
        fileOpenerProvider.overrideWithValue(
          _FakeOpener(
            export(
              bookmarks: [_companion('umar')],
              progress: [_p('abu-bakr.hijrah')],
            ),
          ),
        ),
        readingProgressRepositoryProvider.overrideWith(
          (ref) => _FailingProgress(ref.watch(appDatabaseProvider)),
        ),
      ],
    );
    await app.pump(tester);
    final before = store.getString(SettingsKeys.reconciledContent);
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'استيراد'));
    await tester.pumpAndSettle();
    expect(
      find.text('تعذّر الاستيراد، ولم يتغيّر شيء على هذا الجهاز.'),
      findsOneWidget,
    );
    expect(await saved(app), isEmpty);
    expect(store.getString(SettingsKeys.reconciledContent), before);
  });

  testApp('an import that fails part-way writes nothing', (tester) async {
    tall(tester);
    final app = AppUnderTest(
      location: '/settings',
      overrides: [
        readingProgressRepositoryProvider.overrideWith(
          (ref) => _FailingProgress(ref.watch(appDatabaseProvider)),
        ),
      ],
    );
    await app.pump(tester);
    // The saved item is written first; the position then fails.
    final review = LeitnerScheduler(
      clock: () => DateTime(2026, 11, 9),
    ).answer(questionKey: 'kunya:ali', correct: false);
    final plan = ImportPlan(
      reviewsToSave: [review],
      journeysToSave: [
        JourneyEnrollment(
          journeyId: 'meet-the-companions',
          startedAt: DateTime.utc(2026, 11, 9),
          updatedAt: DateTime.utc(2026, 11, 9),
          paused: false,
        ),
      ],
      journeyStepsToSave: [
        JourneyStepProgress(
          journeyId: 'meet-the-companions',
          stepId: 'meet-the-companions.abu-bakr',
          startedAt: DateTime.utc(2026, 11, 9),
          updatedAt: DateTime.utc(2026, 11, 9),
        ),
      ],
      newBookmarks: [_companion('umar')],
      progressToSave: [_p('abu-bakr.hijrah')],
      keptBookmarks: 0,
      keptPositions: 0,
    );
    await expectLater(
      app.container.read(readingDataTransferProvider).apply(plan),
      throwsA(isA<StateError>()),
    );
    expect(await saved(app), isEmpty);
    expect(await app.container.read(reviewRepositoryProvider).all(), isEmpty);
    expect(
      await app.container.read(journeyRepositoryProvider).enrollments(),
      isEmpty,
    );
    expect(
      await app.container.read(journeyRepositoryProvider).steps(),
      isEmpty,
    );
  });

  testApp('cancelling the confirmation writes nothing', (tester) async {
    final app = await settings(
      tester,
      file: export(bookmarks: [_companion('umar')]),
    );
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(await saved(app), isEmpty);
  });

  testApp('cancelling the file chooser does nothing', (tester) async {
    await settings(tester);
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
  });

  testApp('a file from elsewhere is refused and nothing changes', (
    tester,
  ) async {
    final app = await settings(
      tester,
      file: '{"bookmarks": []}',
      bookmarks: [_companion('ali')],
    );
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(
      find.text('هذا الملف ليس تصديرًا لبيانات القراءة من هذا التطبيق.'),
      findsOneWidget,
    );
    await tester.tap(find.text('حسنًا'));
    await tester.pumpAndSettle();
    expect((await saved(app)).single.targetId, 'ali');
  });

  testApp('an invalid record names where it is', (tester) async {
    final file = export(
      progress: [_p('abu-bakr.hijrah')],
    ).replaceFirst('"fraction": 0.4', '"fraction": 4');
    await settings(tester, file: file);
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(find.textContaining('progress[0].fraction'), findsOneWidget);
  });

  testApp('a file with nothing new says so', (tester) async {
    final hijrah = _p('abu-bakr.hijrah', day: 5);
    await settings(
      tester,
      file: export(progress: [hijrah]),
      progress: [hijrah],
    );
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(
      find.text('لا جديد في هذا الملف؛ كل ما فيه موجود على هذا الجهاز.'),
      findsOneWidget,
    );
  });

  testApp('imported data is checked against the content like a new build', (
    tester,
  ) async {
    final file = export(
      bookmarks: [_companion('no-such-companion')],
      progress: [_p('abu-bakr.hijrah'), _p('abu-bakr.no-such-section')],
    );
    final app = await settings(tester, file: file);
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'استيراد'));
    await tester.pumpAndSettle();
    // A position in a passage that does not exist cannot be shown: dropped.
    expect((await positions(app)).map((p) => p.targetId), ['abu-bakr.hijrah']);
    // A saved item is never deleted; Saved shows it as unavailable.
    expect((await saved(app)).single.targetId, 'no-such-companion');
  });

  testApp('a later position on this device is not moved back', (tester) async {
    final app = await settings(
      tester,
      file: export(
        bookmarks: [_companion('umar')],
        progress: [_p('abu-bakr.hijrah', fraction: 0.1)],
      ),
      progress: [_p('abu-bakr.hijrah', fraction: 0.8, day: 9)],
    );
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'استيراد'));
    await tester.pumpAndSettle();
    expect((await positions(app)).single.fraction, 0.8);
    expect((await saved(app)).single.targetId, 'umar');
  });
  testApp('review-only history exports and imports onto a fresh device', (
    tester,
  ) async {
    final share = RecordingShare();
    final source = await settings(tester, share: share);
    final original = await source.container
        .read(reviewRepositoryProvider)
        .recordAnswer('kunya:ali', correct: false);
    await tester.pumpAndSettle();
    await tester.tap(find.text('تصدير بيانات القراءة'));
    await tester.pumpAndSettle();
    final file = share.files.single.content;
    expect(
      (decodeArchive(file) as ArchiveDecoded)
          .archive
          .reviews
          .single
          .questionKey,
      original.questionKey,
    );

    final fresh = await settings(tester, file: file);
    await tester.tap(find.text('استيراد بيانات القراءة'));
    await tester.pumpAndSettle();
    expect(find.textContaining('سجلات مراجعة ستُضاف'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'استيراد'));
    await tester.pumpAndSettle();
    final restored =
        (await fresh.container.read(reviewRepositoryProvider).all()).single;
    expect(restored.questionKey, original.questionKey);
    expect(restored.dueOn, original.dueOn);
    expect(restored.timesWrong, 1);
    expect(restored.lastAnsweredAt, original.lastAnsweredAt);
  });
}
