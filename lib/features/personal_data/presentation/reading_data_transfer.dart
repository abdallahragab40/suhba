import 'dart:convert';
import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:suhba/app/reconciliation/user_data_reconciliation.dart';
import 'package:suhba/core/database/database_provider.dart';
import 'package:suhba/core/share/share_service.dart';
import 'package:suhba/core/storage/settings_store.dart';
import 'package:suhba/features/bookmarks/presentation/bookmark_providers.dart';
import 'package:suhba/features/journeys/presentation/journey_providers.dart';
import 'package:suhba/features/personal_data/data/file_opener.dart';
import 'package:suhba/features/personal_data/domain/reading_data_archive.dart';
import 'package:suhba/features/reading_progress/presentation/progress_providers.dart';
import 'package:suhba/features/review/presentation/review_providers.dart';
import 'package:suhba/shared/content/providers.dart';

/// What choosing a file to import produced.
sealed class ImportChoice {
  const ImportChoice();
}

/// The reader cancelled the file chooser.
final class ImportCancelled extends ImportChoice {
  const ImportCancelled();
}

/// The file was refused; nothing was written.
final class ImportRefused extends ImportChoice {
  const ImportRefused(this.problem, [this.where]);
  final ArchiveProblem problem;
  final String? where;
}

/// The file is valid; [plan] says what importing it would change.
final class ImportReady extends ImportChoice {
  const ImportReady(this.plan);
  final ImportPlan plan;
}

/// How an import that was saved ended; one that failed is rolled back and
/// throws instead.
enum ImportOutcome {
  /// Saved, and all of it checked against the content.
  checked,

  /// Saved, but something could not be checked; tried again at the next
  /// start.
  unchecked,
}

/// The data is too large for a file that could be imported again.
class ExportTooLarge implements Exception {
  const ExportTooLarge();
}

/// Export and import of saved items and reading positions (E10).
class ReadingDataTransfer {
  ReadingDataTransfer(this._ref);

  final Ref _ref;

  /// Everything to export, as of now.
  Future<ReadingDataArchive> snapshot() => _ref
      .read(appDatabaseProvider)
      .transaction(
        () async => ReadingDataArchive(
          journeys: await _ref.read(journeyRepositoryProvider).enrollments(),
          journeySteps: await _ref.read(journeyRepositoryProvider).steps(),
          reviews: await _ref.read(reviewRepositoryProvider).all(),
          bookmarks: await _ref.read(bookmarkRepositoryProvider).all(),
          progress: await _ref.read(readingProgressRepositoryProvider).all(),
          exportedAt: _ref.read(clockProvider)(),
          contentVersion: _ref
              .read(contentManifestProvider)
              .value
              ?.contentVersion,
        ),
      );

  /// The export's file name, dated by the device's local day.
  String fileName(DateTime when) {
    String two(int n) => n.toString().padLeft(2, '0');
    return 'suhba-reading-data-'
        '${when.year}-${two(when.month)}-${two(when.day)}.json';
  }

  /// Hands the export file to the share sheet (to save it or send it).
  /// Throws [ExportTooLarge] rather than share a file that [choose] would
  /// refuse.
  Future<void> export({String? subject, Rect? origin}) async {
    final archive = await snapshot();
    final bytes = utf8.encode(encodeArchive(archive));
    if (bytes.length > ReadingDataArchive.maxBytes) {
      throw const ExportTooLarge();
    }
    await _ref
        .read(shareServiceProvider)
        .shareFile(
          bytes,
          fileName: fileName(archive.exportedAt.toLocal()),
          mimeType: 'application/json',
          subject: subject,
          origin: origin,
        );
  }

  /// Lets the reader choose a file and works out what importing it would
  /// do, without writing anything.
  Future<ImportChoice> choose() async {
    final String? text;
    try {
      text = await _ref.read(fileOpenerProvider).openJsonText();
    } on FileTooLarge {
      return const ImportRefused(ArchiveProblem.tooLarge);
    }
    if (text == null) return const ImportCancelled();
    return switch (decodeArchive(text)) {
      ArchiveRejected(:final problem, :final where) => ImportRefused(
        problem,
        where,
      ),
      ArchiveDecoded(:final archive) => ImportReady(
        planImport(
          localBookmarks: await _ref.read(bookmarkRepositoryProvider).all(),
          localProgress: await _ref
              .read(readingProgressRepositoryProvider)
              .all(),
          localJourneys: await _ref
              .read(journeyRepositoryProvider)
              .enrollments(),
          localJourneySteps: await _ref.read(journeyRepositoryProvider).steps(),
          localReviews: await _ref.read(reviewRepositoryProvider).all(),
          archive: archive,
        ),
      ),
    };
  }

  /// Writes [plan] in one transaction (all of it or none, and throws if
  /// none), then checks the
  /// result against the content as on a new build: positions in passages
  /// that no longer exist are dropped, and positions in edited passages are
  /// kept but not restored silently.
  Future<ImportOutcome> apply(ImportPlan plan) async {
    final settings = _ref.read(settingsStoreProvider);
    final checkedBuild =
        settings.getString(SettingsKeys.reconciledContent) ?? '';
    // Before anything is written: were the app closed half-way, the next
    // start would check what was imported.
    await settings.setString(SettingsKeys.reconciledContent, '');
    try {
      await _save(plan);
    } on Object {
      await settings.setString(SettingsKeys.reconciledContent, checkedBuild);
      rethrow;
    }
    try {
      final manifest = await _ref.read(contentManifestProvider.future);
      final report = await reconcileUserData(
        content: _ref.read(contentRepositoryProvider),
        bookmarks: _ref.read(bookmarkRepositoryProvider),
        progress: _ref.read(readingProgressRepositoryProvider),
        contentVersion: manifest.contentVersion,
        journeys: _ref.read(journeyRepositoryProvider),
        clock: _ref.read(clockProvider),
      );
      if (!report.complete) return ImportOutcome.unchecked;
      await settings.setString(
        SettingsKeys.reconciledContent,
        contentBuildOf(manifest),
      );
      return ImportOutcome.checked;
    } on Object {
      return ImportOutcome.unchecked;
    }
  }

  Future<void> _save(ImportPlan plan) {
    final bookmarks = _ref.read(bookmarkRepositoryProvider);
    final progress = _ref.read(readingProgressRepositoryProvider);
    return _ref.read(appDatabaseProvider).transaction(() async {
      final journeys = _ref.read(journeyRepositoryProvider);
      final local = await journeys.enrollments();
      for (final e in plan.journeysToSave) {
        final old = local.where((j) => j.journeyId == e.journeyId).firstOrNull;
        if (old != null && old.startedAt != e.startedAt) {
          await journeys.clearSteps(e.journeyId);
        }
        await journeys.saveEnrollment(e);
      }
      for (final s in plan.journeyStepsToSave) {
        await journeys.saveStep(s);
      }
      for (final r in plan.reviewsToSave) {
        await _ref.read(reviewRepositoryProvider).save(r);
      }
      for (final b in plan.newBookmarks) {
        await bookmarks.restore(b);
      }
      for (final p in plan.progressToSave) {
        await progress.save(p);
      }
    });
  }
}

final readingDataTransferProvider = Provider<ReadingDataTransfer>(
  ReadingDataTransfer.new,
);
